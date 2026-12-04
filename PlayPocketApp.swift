import SwiftUI

@main
struct PlayPocketApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }
    }
}

struct Entry: Identifiable {
    let id = UUID()
    let title: String
    let tokens: Int
}

struct ContentView: View {
    @State private var entries = [Entry(title: "Starting play tokens", tokens: 100)]
    @State private var note = ""
    @State private var amount = 5

    private var balance: Int { entries.reduce(0) { $0 + $1.tokens } }

    var body: some View {
        NavigationStack {
            List {
                Section("Play balance") {
                    Text("\(balance) tokens").font(.largeTitle.bold())
                }
                Section("Spend tokens") {
                    TextField("What is it for?", text: $note)
                    Stepper("\(amount) tokens", value: $amount, in: 1...50)
                    Button("Spend") {
                        entries.insert(Entry(title: note.isEmpty ? "Practice spend" : note,
                                             tokens: -amount), at: 0)
                        note = ""
                    }
                    .disabled(amount > balance)
                }
                Section("History") {
                    ForEach(entries) { entry in
                        LabeledContent(entry.title, value: "\(entry.tokens) tokens")
                    }
                }
            }
            .navigationTitle("PlayPocket")
            .tint(.indigo)
            .safeAreaInset(edge: .top) {
                Text("DEMO ONLY: NO REAL MONEY")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding(8)
                    .background(.yellow)
                    .foregroundStyle(.black)
            }
        }
    }
}
