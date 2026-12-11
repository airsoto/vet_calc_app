import SwiftUI

struct SpecialtyCard: View {
    let specialty: Specialty
    let language: AppLanguage

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(Color.white)

                Image(specialty.assetName)
                    .resizable()
                    .scaledToFit()
                    .padding(10)
            }
            .aspectRatio(1, contentMode: .fit)

            VStack(alignment: .leading, spacing: 5) {
                Text(specialty.name.value(for: language))
                    .font(.headline)
                    .foregroundStyle(AppTheme.primaryText)
                    .lineLimit(2)

                Text(specialty.description.value(for: language))
                    .font(.caption)
                    .foregroundStyle(AppTheme.secondaryText)
                    .lineLimit(2)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(12)
        .background(AppTheme.navyRaised)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.cardRadius, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: AppTheme.cardRadius, style: .continuous)
                .stroke(AppTheme.turquoise.opacity(0.14), lineWidth: 1)
        }
        .accessibilityElement(children: .combine)
    }
}

