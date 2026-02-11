import SwiftUI

struct TodayScheduleView: View {
    @EnvironmentObject private var store: AppStore

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(store.medications) { med in
                        DoseRowView(med: med) {
                            store.markTaken(med)
                        }
                    }
                } header: {
                    Text("Today’s Schedule")
                }
            }
            .navigationTitle(todayTitle)
        }
    }

    private var todayTitle: String {
        let f = DateFormatter()
        f.dateStyle = .medium
        return f.string(from: Date())
    }
}
