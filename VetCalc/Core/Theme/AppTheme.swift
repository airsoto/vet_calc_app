import SwiftUI

enum AppTheme {
    static let navy = Color(red: 23 / 255, green: 35 / 255, blue: 52 / 255)
    static let navyRaised = Color(red: 33 / 255, green: 48 / 255, blue: 68 / 255)
    static let turquoise = Color(red: 82 / 255, green: 217 / 255, blue: 192 / 255)
    static let turquoiseSoft = turquoise.opacity(0.14)
    static let primaryText = Color.white
    static let secondaryText = Color.white.opacity(0.68)

    static let cardRadius: CGFloat = 22
}

