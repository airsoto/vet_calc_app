import SwiftUI

struct AppRootView: View {
    @AppStorage("appLanguage") private var storedLanguage = AppLanguage.spanish.rawValue

    private var language: Binding<AppLanguage> {
        Binding(
            get: { AppLanguage(rawValue: storedLanguage) ?? .spanish },
            set: { storedLanguage = $0.rawValue }
        )
    }

    var body: some View {
        NavigationStack {
            HomeView(language: language)
        }
        .tint(AppTheme.turquoise)
        .preferredColorScheme(.dark)
    }
}

#Preview {
    AppRootView()
}

