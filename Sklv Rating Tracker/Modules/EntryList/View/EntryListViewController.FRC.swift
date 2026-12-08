import UIKit
import CoreData
import SklvKit

extension EntryListViewController: NSFetchedResultsControllerDelegate {
    func controller(
        _ controller: NSFetchedResultsController<any NSFetchRequestResult>,
        didChange anObject: Any,
        at indexPath: IndexPath?,
        for type: NSFetchedResultsChangeType,
        newIndexPath: IndexPath?
    ) {
        switch type {
        case .insert:
            guard var newIndexPath else { return }
            newIndexPath.row += Extra.Row.unassigned
            insertRow(at: newIndexPath)

        case .delete:
            guard var indexPath else { return }
            indexPath.row += Extra.Row.unassigned
            deleteRow(at: indexPath)

            if let objectID = (anObject as? NSManagedObject)?.objectID {
                deletedObjectIDs.insert(objectID)
            }

        case .update:
            guard var indexPath else { return }
            indexPath.row += Extra.Row.unassigned
            reloadRow(at: indexPath)

        case .move:
            guard var indexPath, var newIndexPath else { return }

            indexPath.row += Extra.Row.unassigned
            newIndexPath.row += Extra.Row.unassigned

            deleteRow(at: indexPath)
            insertRow(at: newIndexPath)

        default: break
        }
    }

    func controllerWillChangeContent(_ controller: NSFetchedResultsController<any NSFetchRequestResult>) {
        beginUpdates()
    }

    func controllerDidChangeContent(_ controller: NSFetchedResultsController<any NSFetchRequestResult>) {
        endUpdates()

        if !deletedObjectIDs.isEmpty {
            logic.didDeleteItems(with: deletedObjectIDs)
            deletedObjectIDs = []
        }
    }
}
