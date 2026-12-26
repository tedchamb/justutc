import Foundation

struct UTCClock {
    private static let formatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = .gmt
        formatter.dateFormat = "HH:mm 'UTC'"
        return formatter
    }()

    let title: String
    let nextMinute: Date

    init(at date: Date) {
        title = Self.formatter.string(from: date)
        let minute = floor(date.timeIntervalSinceReferenceDate / 60)
        nextMinute = Date(timeIntervalSinceReferenceDate: (minute + 1) * 60)
    }
}
