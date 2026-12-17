import UIKit

extension UIImage {
    static func commandClick(pointSize: CGFloat = 17, spacing: CGFloat = 4) -> UIImage? {
        let configuration = SymbolConfiguration(pointSize: pointSize, weight: .medium)

        guard
            let command = UIImage(systemName: "command.square", withConfiguration: configuration),
            let click = UIImage(systemName: "cursorarrow.click", withConfiguration: configuration)
        else {
            return nil
        }

        let commandSize = command.size
        let clickSize = click.size

        let size = CGSize(
            width: commandSize.width + spacing + clickSize.width,
            height: max(commandSize.height, clickSize.height)
        )

        let commandPoint = CGPoint(
            x: 0,
            y: (size.height - command.size.height) / 2
        )

        let clickPoint = CGPoint(
            x: commandSize.width + spacing,
            y: (size.height - clickSize.height) / 2
        )

        let renderer = UIGraphicsImageRenderer(size: size)

        let image = renderer.image { _ in
            command.draw(at: commandPoint)
            click.draw(at: clickPoint)
        }

        return image.withRenderingMode(.alwaysTemplate)
    }
}
