enum BaseModel {
    case largeTitleHeaderModel(LargeTitleHeaderView.Model)
    case spacerHeaderModel(SpacerHeaderView.Model)
    case standardHeaderModel(StandardHeaderView.Model)

    case spacerFooterModel(SpacerFooterView.Model)

    case entryCellModel(EntryCell.Model)
    case entryListCellModel(EntryListCell.Model)
    case iconButtonsCellModel(IconButtonsCell.Model)
    case listNameCellModel(ListNameCell.Model)
    case menuCellModel(MenuCell.Model)
    case notesCellModel(NotesCell.Model)
    case photoButtonsCellModel
    case pictureCellModel(PictureCell.Model)
    case rateAppTextCellModel(RateAppTextCell.Model)
    case ratingCellModel(RatingCell.Model)
    case spacerCellModel(SpacerCell.Model)
    case titleInputCellModel(TitleInputCell.Model)
}
