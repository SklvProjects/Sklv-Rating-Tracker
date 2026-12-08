import UIKit
import CoreData
import SklvKit

extension EntriesViewController: NSFetchedResultsControllerDelegate {
    func controller(
        _ controller: NSFetchedResultsController<any NSFetchRequestResult>,
        didChange anObject: Any,
        at indexPath: IndexPath?,
        for type: NSFetchedResultsChangeType,
        newIndexPath: IndexPath?
    ) {
        switch type {
        case .insert:
            guard let newIndexPath else { return }

            let sectionIndex = newIndexPath.row + Extra.Section.title
            let indexPath = IndexPath(row: 0, section: sectionIndex)

            insertSection(sectionIndex)
            insertRow(at: indexPath)

        case .delete:
            guard let indexPath else { return }

            let sectionIndex = indexPath.row + Extra.Section.title
            let rowIndexPath = IndexPath(row: 0, section: sectionIndex)

            deleteRow(at: rowIndexPath)
            deleteSection(sectionIndex)

            if let objectID = (anObject as? NSManagedObject)?.objectID {
                deletedObjectIDs.insert(objectID)
            }

        case .update:
            guard let indexPath else { return }

            let sectionIndex = indexPath.row + Extra.Section.title
            let rowIndexPath = IndexPath(row: 0, section: sectionIndex)

            reloadRow(at: rowIndexPath)

        case .move:
            guard let indexPath, let newIndexPath else { return }

            let sectionIndex = indexPath.row + Extra.Section.title
            let newSectionIndex = newIndexPath.row + Extra.Section.title

            let rowIndexPath = IndexPath(row: 0, section: sectionIndex)
            let newRowIndexPath = IndexPath(row: 0, section: newSectionIndex)

            deleteRow(at: rowIndexPath)
            deleteSection(sectionIndex)

            insertSection(newSectionIndex)
            insertRow(at: newRowIndexPath)

        default: break
        }
    }

    func controllerWillChangeContent(_ controller: NSFetchedResultsController<any NSFetchRequestResult>) {
        beginUpdates()
    }

    func controllerDidChangeContent(_ controller: NSFetchedResultsController<any NSFetchRequestResult>) {
        endUpdates()
        logic.dataDidChange()

        if !deletedObjectIDs.isEmpty {
            logic.didDeleteItems(with: deletedObjectIDs)
            deletedObjectIDs = []
        }
    }
}
