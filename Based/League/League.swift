import Foundation

enum League: String, CaseIterable, Codable, Sendable {
    case mlb
    case wpbl

    var displayName: String {
        switch self {
        case .mlb: return "MLB"
        case .wpbl: return "WPBL"
        }
    }

    var fullName: String {
        switch self {
        case .mlb: return "Major League Baseball"
        case .wpbl: return "Women's Pro Baseball League"
        }
    }

    /// The league every fresh install starts on.
    static let `default`: League = .mlb

    /// Whether this league's pitch data includes strike-zone coordinates (x/z).
    /// WPBL never populates them, so views should hide the pitch box entirely
    /// rather than showing it empty between batters.
    var supportsPitchLocation: Bool {
        switch self {
        case .mlb: return true
        case .wpbl: return false
        }
    }
}
