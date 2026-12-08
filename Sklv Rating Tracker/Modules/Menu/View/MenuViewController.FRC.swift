import CoreData
import SklvKit

extension MenuViewController: NSFetchedResultsControllerDelegate {
    func controller(
        _ controller: NSFetchedResultsController<any NSFetchRequestResult>,
        didChange anObject: Any,
        at indexPath: IndexPath?,
        for type: NSFetchedResultsChangeType,
        newIndexPath: IndexPath?
    ) {
        guard !changeIsUserDriven else { return }

        switch type {
        case .insert:
            guard let newIndexPath else { return }
            insertRow(at: newIndexPath)

        case .delete:
            guard let indexPath else { return }
            deleteRow(at: indexPath)

            if let objectID = (anObject as? NSManagedObject)?.objectID {
                deletedObjectIDs.insert(objectID)
            }

        case .update:
            guard let indexPath else { return }
            reloadRow(at: indexPath)

            if let objectID = (anObject as? NSManagedObject)?.objectID {
                updatedObjectIDs.insert(objectID)
            }

        case .move:
            guard let indexPath, let newIndexPath else { return }
            deleteRow(at: indexPath)
            insertRow(at: newIndexPath)

            if let objectID = (anObject as? NSManagedObject)?.objectID {
                updatedObjectIDs.insert(objectID)
            }

        default: break
        }
    }

    func controller(
        _ controller: NSFetchedResultsController<any NSFetchRequestResult>,
        didChange sectionInfo: any NSFetchedResultsSectionInfo,
        atSectionIndex sectionIndex: Int,
        for type: NSFetchedResultsChangeType
    ) {
        guard !changeIsUserDriven else { return }

        switch type {
        case .insert: insertSection(sectionIndex)
        case .delete: deleteSection(sectionIndex)
        case .update: reloadSection(sectionIndex)
        default: break
        }
    }

    func controllerWillChangeContent(_ controller: NSFetchedResultsController<any NSFetchRequestResult>) {
        guard !changeIsUserDriven else { return }
        beginUpdates()
    }

    func controllerDidChangeContent(_ controller: NSFetchedResultsController<any NSFetchRequestResult>) {
        if !changeIsUserDriven {
            endUpdates()
            logic.dataDidChange()

            if !deletedObjectIDs.isEmpty {
                logic.didDeleteItems(with: deletedObjectIDs)
                deletedObjectIDs = []
            }

            if !updatedObjectIDs.isEmpty {
                logic.didUpdateItems(with: updatedObjectIDs)
                updatedObjectIDs = []
            }
        } else {
            changeIsUserDriven = false
        }
    }
}
