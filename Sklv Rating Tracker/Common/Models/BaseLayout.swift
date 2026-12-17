import SklvKit

enum BaseLayout {
    case largeTitleHeaderLayout(LargeTitleHeaderView.Layout)
    case spacerHeaderLayout
    case standardHeaderLayout(StandardHeaderView.Layout)

    case spacerFooterLayout

    case entryCellLayout(EntryCell.Layout)
    case entryListCellLayout(EntryListCell.Layout)
    case iconButtonsCellLayout(IconButtonsCell.Layout)
    case listNameCellLayout(ListNameCell.Layout)
    case menuCellLayout(MenuCell.Layout)
    case notesCellLayout(NotesCell.Layout)
    case photoButtonsCellLayout(PhotoButtonsCell.Layout)
    case pictureCellLayout(PictureCell.Layout)
    case rateAppTextCellLayout(RateAppTextCell.Layout)
    case ratingCellLayout(RatingCell.Layout)
    case spacerCellLayout
    case titleInputCellLayout(TitleInputCell.Layout)
}

extension BaseLayout: LayoutContainer {
    var unwrappedLayout: Any? {
        switch self {
        case .largeTitleHeaderLayout(let layout): return layout
        case .spacerHeaderLayout: return nil
        case .standardHeaderLayout(let layout): return layout

        case .spacerFooterLayout: return nil

        case .entryCellLayout(let layout): return layout
        case .entryListCellLayout(let layout): return layout
        case .iconButtonsCellLayout(let layout): return layout
        case .listNameCellLayout(let layout): return layout
        case .menuCellLayout(let layout): return layout
        case .notesCellLayout(let layout): return layout
        case .photoButtonsCellLayout(let layout): return layout
        case .pictureCellLayout(let layout): return layout
        case .rateAppTextCellLayout(let layout): return layout
        case .ratingCellLayout(let layout): return layout
        case .spacerCellLayout: return nil
        case .titleInputCellLayout(let layout): return layout
        }
    }
}
