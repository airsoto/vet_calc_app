import Foundation

enum SpecialtyCatalog {
    static let all: [Specialty] = [
        specialty("cardiology", "Cardiología", "Cardiology", "Evaluación cardiovascular", "Cardiovascular assessment", "specialty-cardiology"),
        specialty("neurology", "Neurología", "Neurology", "Evaluación neurológica", "Neurologic assessment", "specialty-neurology"),
        specialty("nephrology", "Nefrología", "Nephrology", "Función renal y fluidos", "Renal function and fluids", "specialty-nephrology"),
        specialty("gastroenterology", "Gastroenterología", "Gastroenterology", "Aparato digestivo", "Digestive system", "specialty-gastroenterology"),
        specialty("endocrinology", "Endocrinología", "Endocrinology", "Trastornos endocrinos", "Endocrine disorders", "specialty-endocrinology"),
        specialty("hematology", "Hematología", "Hematology", "Sangre y coagulación", "Blood and coagulation", "specialty-hematology"),
        specialty("respiratory", "Respiratorio", "Respiratory", "Función respiratoria", "Respiratory function", "specialty-respiratory"),
        specialty("anesthesia", "Anestesia", "Anesthesia", "Planificación anestésica", "Anesthetic planning", "specialty-anesthesia"),
        specialty("emergency", "Urgencias y críticos", "Emergency & critical care", "Atención inmediata y UCI", "Immediate and ICU care", "specialty-emergency"),
        specialty("pharmacology", "Farmacología", "Pharmacology", "Dosificación y administración", "Dosage and administration", "specialty-pharmacology"),
        specialty("diagnostics", "Diagnóstico", "Diagnostics", "Pruebas y valores clínicos", "Clinical tests and values", "specialty-diagnostics"),
        specialty("infectious", "Infecciosas", "Infectious diseases", "Enfermedades infecciosas", "Infectious diseases", "specialty-infectious"),
        specialty("oncology", "Oncología", "Oncology", "Evaluación oncológica", "Oncologic assessment", "specialty-oncology"),
        specialty("dermatology", "Dermatología", "Dermatology", "Piel y anexos", "Skin and adnexa", "specialty-dermatology"),
        specialty("ophthalmology", "Oftalmología", "Ophthalmology", "Evaluación ocular", "Ocular assessment", "specialty-ophthalmology"),
        specialty("dentistry", "Odontología", "Dentistry", "Salud oral y dental", "Oral and dental health", "specialty-dentistry")
    ]

    private static func specialty(
        _ id: String,
        _ spanishName: String,
        _ englishName: String,
        _ spanishDescription: String,
        _ englishDescription: String,
        _ assetName: String
    ) -> Specialty {
        Specialty(
            id: id,
            name: LocalizedText(spanish: spanishName, english: englishName),
            description: LocalizedText(spanish: spanishDescription, english: englishDescription),
            assetName: assetName
        )
    }
}

