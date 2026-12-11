import Foundation

struct LocalizedText: Hashable {
    let spanish: String
    let english: String

    func value(for language: AppLanguage) -> String {
        switch language {
        case .spanish: spanish
        case .english: english
        }
    }
}

