import SwiftUI

struct HomeView: View {
    @Binding var language: AppLanguage
    @State private var searchText = ""

    private let columns = [
        GridItem(.flexible(), spacing: 14),
        GridItem(.flexible(), spacing: 14)
    ]

    private var filteredSpecialties: [Specialty] {
        guard !searchText.isEmpty else { return SpecialtyCatalog.all }
        return SpecialtyCatalog.all.filter {
            $0.name.spanish.localizedCaseInsensitiveContains(searchText) ||
            $0.name.english.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {
        ZStack {
            AppTheme.navy.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    header
                    searchField

                    Text(language == .spanish ? "Especialidades" : "Specialties")
                        .font(.title2.bold())
                        .foregroundStyle(AppTheme.primaryText)

                    LazyVGrid(columns: columns, spacing: 14) {
                        ForEach(filteredSpecialties) { specialty in
                            NavigationLink(value: specialty) {
                                SpecialtyCard(specialty: specialty, language: language)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding(.horizontal, 18)
                .padding(.bottom, 28)
            }
        }
        .toolbar(.hidden, for: .navigationBar)
        .navigationDestination(for: Specialty.self) { specialty in
            SpecialtyDetailView(specialty: specialty, language: language)
        }
    }

    private var header: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 5) {
                Text("VET CALC")
                    .font(.system(size: 30, weight: .black, design: .rounded))
                    .foregroundStyle(AppTheme.primaryText)
                Text(language == .spanish ? "Herramientas clínicas veterinarias" : "Veterinary clinical tools")
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.turquoise)
            }

            Spacer()
            LanguagePicker(language: $language)
        }
        .padding(.top, 12)
    }

    private var searchField: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(AppTheme.turquoise)
            TextField(language == .spanish ? "Buscar especialidad" : "Search specialty", text: $searchText)
                .foregroundStyle(AppTheme.primaryText)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
        }
        .padding(.horizontal, 16)
        .frame(height: 50)
        .background(AppTheme.navyRaised)
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

#Preview {
    NavigationStack {
        HomeView(language: .constant(.spanish))
    }
}

