import SwiftUI

struct LanguagePicker: View {
    @Binding var language: AppLanguage

    var body: some View {
        HStack(spacing: 4) {
            ForEach(AppLanguage.allCases) { option in
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        language = option
                    }
                } label: {
                    Text(option.shortLabel)
                        .font(.caption.weight(.bold))
                        .foregroundStyle(language == option ? AppTheme.navy : AppTheme.secondaryText)
                        .frame(width: 38, height: 30)
                        .background(language == option ? AppTheme.turquoise : Color.clear)
                        .clipShape(Capsule())
                }
                .accessibilityLabel(option.accessibilityLabel)
                .accessibilityAddTraits(language == option ? .isSelected : [])
            }
        }
        .padding(4)
        .background(AppTheme.navyRaised)
        .clipShape(Capsule())
    }
}

