import Foundation

extension String {
    static func formattedRating(for value: Int) -> String {
        if value == 100 {
            10.formatted(.number)
        } else if Localized.ratingSeparator == "currentLocaleRatingSeparator" {
            (Double(value) / 10).formatted(.number.precision(.fractionLength(1)))
        } else {
            (value / 10).formatted(.number) + Localized.ratingSeparator + (value % 10).formatted(.number)
        }
    }
}
