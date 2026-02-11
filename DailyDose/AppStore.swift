import Foundation

final class AppStore: ObservableObject {
    @Published var medications: [Medication] = [
        Medication(name: "Vitamin D", dosage: "1000 IU", time: Date().addingTimeInterval(60 * 60)),
        Medication(name: "Omega 3", dosage: "1 capsule", time: Date().addingTimeInterval(-20 * 60))
    ]

    @Published var history: [DoseLog] = []

    func addMedication(name: String, dosage: String, time: Date, startDate: Date?, endDate: Date?) {
        let med = Medication(name: name, dosage: dosage, time: time, startDate: startDate, endDate: endDate)
        medications.append(med)
    }

    func markTaken(_ med: Medication) {
        history.insert(DoseLog(medicationName: med.name, dosage: med.dosage, takenAt: Date(), status: .taken), at: 0)

        if let idx = medications.firstIndex(where: { $0.id == med.id }) {
            medications[idx].lastTakenAt = Date()
        }
    }
}
