import UIKit
import SklvKit

extension NotesCell {
    struct Layout {
        let notesFrame: CGRect
    }

    static func calcMetrics(
        for width: CGFloat,
        with model: Model,
        fonts: Fonts,
        metrics: Metrics
    ) -> (height: CGFloat, layout: Layout) {
        let inset = Metrics.Constants.contentInset
        let textSpacing = metrics.textSpacing
        let standardHeight = metrics.standardCellHeight

        let notesFont = Style.Font.notes(from: fonts)
        let notesWidth = width - inset * 2
        let notesHeight = max(
            model.notes.height(
                width: notesWidth,
                font: notesFont,
                numberOfLines: 0
            ),
            notesFont.lineHeight
        ) + textSpacing * 2

        let notesSize = CGSize(width: notesWidth, height: notesHeight)

        let height = max(notesHeight, standardHeight)

        let notesPoint = CGPoint(
            x: inset,
            y: ((height - notesHeight) / 2).rounded()
        )

        return (
            height: height,
            layout: Layout(
                notesFrame: CGRect(origin: notesPoint, size: notesSize)
            )
        )
    }
}
