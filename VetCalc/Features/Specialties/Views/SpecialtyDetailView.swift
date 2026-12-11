import SwiftUI

struct SpecialtyDetailView: View {
    let specialty: Specialty
    let language: AppLanguage

    var body: some View {
        ZStack {
            AppTheme.navy.ignoresSafeArea()

            VStack(spacing: 24) {
                ZStack {
                    RoundedRectangle(cornerRadius: 28, style: .continuous)
                        .fill(Color.white)

                    Image(specialty.assetName)
                        .resizable()
                        .scaledToFit()
                        .padding(24)
                }
                .frame(width: 190, height: 190)
                .shadow(color: AppTheme.turquoise.opacity(0.16), radius: 24, y: 10)

                VStack(spacing: 8) {
                    Text(specialty.name.value(for: language))
                        .font(.largeTitle.bold())
                        .multilineTextAlignment(.center)
                        .foregroundStyle(AppTheme.primaryText)

                    Text(specialty.description.value(for: language))
                        .font(.body)
                        .foregroundStyle(AppTheme.secondaryText)
                }

                VStack(spacing: 12) {
                    Image(systemName: "plus.forwardslash.minus")
                        .font(.system(size: 24, weight: .semibold))
                        .foregroundStyle(AppTheme.turquoise)

                    Text(language == .spanish ? "Calculadoras próximamente" : "Calculators coming soon")
                        .font(.headline)
                        .foregroundStyle(AppTheme.primaryText)

                    Text(language == .spanish
                         ? "Este módulo está preparado para incorporar herramientas clínicas de forma independiente."
                         : "This module is ready for clinical tools to be added independently.")
                        .font(.subheadline)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(AppTheme.secondaryText)
                }
                .frame(maxWidth: .infinity)
                .padding(24)
                .background(AppTheme.navyRaised)
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.cardRadius, style: .continuous))

                Spacer()
            }
            .padding(22)
        }
        .navigationTitle(specialty.name.value(for: language))
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(AppTheme.navy, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
    }
}

