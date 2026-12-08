import UIKit

extension NotesCell {
    enum Style {
        enum Color {
            static let notes = Colors.text
        }

        nonisolated enum Font {
            static func notes(from fonts: Fonts) -> UIFont { fonts.text }
        }
    }
}
