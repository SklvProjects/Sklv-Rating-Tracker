import UIKit
import SklvKit

protocol PhotoButtonsDelegate: AnyObject {
    func didTapPhotoButton()
    func didTapLivePhotoButton()
    func didTapScreenshotButton()
    func didTapCancelPhotoButton()
}

final class PhotoButtonsCell: UITableViewCell, Layoutable {
    private let photoButton = PhotoButton(
        systemImage: Style.Symbol.photo,
        size: Style.Metric.buttonSize,
        iconColor: Style.Color.buttonIcon,
        backgroundColor: Style.Color.buttonBackground
    )

    private let livePhotoButton = PhotoButton(
        systemImage: Style.Symbol.livePhoto,
        size: Style.Metric.buttonSize,
        iconColor: Style.Color.buttonIcon,
        backgroundColor: Style.Color.buttonBackground
    )

    private let screenshotButton = PhotoButton(
        systemImage: Style.Symbol.screenshot,
        size: Style.Metric.buttonSize,
        iconColor: Style.Color.buttonIcon,
        backgroundColor: Style.Color.buttonBackground
    )

    private let cancelPhotoButton = PhotoButton(
        systemImage: Style.Symbol.cancelPhoto,
        size: Style.Metric.buttonSize,
        iconColor: Style.Color.buttonIcon,
        backgroundColor: Style.Color.buttonBackground
    )

    private weak var fonts: Fonts?

    weak var delegate: (any PhotoButtonsDelegate)?

    override func prepareForReuse() {
        super.prepareForReuse()
        delegate = nil
    }

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        configureSelection(withColor: nil)
        backgroundColor = Style.Color.background

        photoButton.addTarget(
            self,
            action: #selector(handlePhotoButtonTap),
            for: .touchUpInside
        )

        livePhotoButton.addTarget(
            self,
            action: #selector(handleLivePhotoButtonTap),
            for: .touchUpInside
        )

        screenshotButton.addTarget(
            self,
            action: #selector(handleScreenshotButtonTap),
            for: .touchUpInside
        )

        cancelPhotoButton.addTarget(
            self,
            action: #selector(handleCancelPhotoButtonTap),
            for: .touchUpInside
        )

        contentView.addSubview(photoButton)
        contentView.addSubview(livePhotoButton)
        contentView.addSubview(screenshotButton)
        contentView.addSubview(cancelPhotoButton)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    @objc private func handlePhotoButtonTap() {
        delegate?.didTapPhotoButton()
    }

    @objc private func handleLivePhotoButtonTap() {
        delegate?.didTapLivePhotoButton()
    }

    @objc private func handleScreenshotButtonTap() {
        delegate?.didTapScreenshotButton()
    }

    @objc private func handleCancelPhotoButtonTap() {
        delegate?.didTapCancelPhotoButton()
    }

    func configure(layout: Layout, fonts: Fonts) {
        if fonts !== self.fonts {
            self.fonts = fonts
            let configuration = Style.SymbolConfiguration.icon(from: fonts)
            photoButton.configure(with: configuration)
            livePhotoButton.configure(with: configuration)
            screenshotButton.configure(with: configuration)
            cancelPhotoButton.configure(with: configuration)
        }

        update(layout: layout)
    }

    func update(layout newLayout: Layout) {
        photoButton.update(origin: newLayout.photoButtonPoint)
        livePhotoButton.update(origin: newLayout.livePhotoButtonPoint)
        screenshotButton.update(origin: newLayout.screenshotButtonPoint)
        cancelPhotoButton.update(origin: newLayout.cancelPhotoButtonPoint)
    }
}
