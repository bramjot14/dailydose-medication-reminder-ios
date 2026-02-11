import Foundation

struct Medication: Identifiable, Equatable {
    let id: UUID
    var name: String
    var dosage: String
    var time: Date
    var startDate: Date?
    var endDate: Date?
    var lastTakenAt: Date?

    init(id: UUID = UUID(),
         name: String,
         dosage: String,
         time: Date,
         startDate: Date? = nil,
         endDate: Date? = nil,
         lastTakenAt: Date? = nil) {
        self.id = id
        self.name = name
        self.dosage = dosage
        self.time = time
        self.startDate = startDate
        self.endDate = endDate
        self.lastTakenAt = lastTakenAt
    }
}
