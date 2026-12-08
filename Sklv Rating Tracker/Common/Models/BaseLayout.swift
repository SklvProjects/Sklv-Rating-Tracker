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
