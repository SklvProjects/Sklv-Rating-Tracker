import CoreGraphics

extension IconButtonsCell {
    struct Layout {
        let buttonPoints: [CGPoint]
    }

    static func calcMetrics(
        for width: CGFloat,
        metrics: Metrics,
        buttonsCount: Int,
        isRTL: Bool
    ) -> (height: CGFloat, layout: Layout) {
        let inset = Metrics.Constants.contentInset
        let buttonWidth = metrics.iconButtonWidth
        let buttonHeight = metrics.iconButtonHeight

        var firstX = max(0, inset - metrics.iconButtonHorizontalInset)
        let firstY = max(0, inset - metrics.iconButtonVerticalInset)

        let contentWidth = width - firstX * 2
        let numbersInOneLine = max(1, Int(contentWidth / buttonWidth))

        var numberOfLines = 1

        if buttonsCount > numbersInOneLine {
            numberOfLines = buttonsCount / numbersInOneLine
            numberOfLines += ((buttonsCount % numbersInOneLine) > 0) ? 1 : 0
        }

        let stepY = buttonHeight
        var y = firstY

        var buttonPoints = Array(repeating: CGPoint.zero, count: buttonsCount)

        if numbersInOneLine == 1 {
            let x = ((width - buttonWidth) / 2).rounded()

            for index in 0..<buttonsCount {
                buttonPoints[index] = CGPoint(x: x, y: y)
                y += stepY
            }
        } else {
            var stepX: CGFloat

            if numbersInOneLine == 2 {
                firstX = ((width - buttonWidth * 2) / 3).rounded()
                stepX = firstX
            } else {
                stepX = contentWidth - buttonWidth * CGFloat(numbersInOneLine)
                stepX = (stepX / CGFloat(numbersInOneLine - 1)).rounded()
            }

            stepX += buttonWidth

            if isRTL {
                firstX = width - firstX - buttonWidth
                stepX = -stepX
            }

            var x = firstX
            var count = 0

            for index in 0..<buttonsCount {
                buttonPoints[index] = CGPoint(x: x, y: y)
                count += 1

                if count < numbersInOneLine {
                    x += stepX
                } else {
                    x = firstX
                    y += stepY
                    count = 0
                }
            }
        }

        let height = stepY * CGFloat(numberOfLines) + firstY * 2

        return (
            height: height,
            layout: Layout(buttonPoints: buttonPoints)
        )
    }
}
