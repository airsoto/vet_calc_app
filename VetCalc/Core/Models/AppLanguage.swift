import Foundation

enum AppLanguage: String, CaseIterable, Identifiable {
    case spanish = "es"
    case english = "en"

    var id: String { rawValue }

    var shortLabel: String { rawValue.uppercased() }

    var accessibilityLabel: String {
        switch self {
        case .spanish: "Español"
        case .english: "English"
        }
    }
}

