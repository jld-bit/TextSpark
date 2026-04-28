import Foundation

@MainActor
final class CompatibilityViewModel: ObservableObject {
    @Published var firstName: String = ""
    @Published var secondName: String = ""
    @Published var currentResult: CompatibilityResult?
    @Published private(set) var savedResults: [CompatibilityResult] = []

    let disclaimerText = "All compatibility scores are randomly generated and for entertainment purposes only."

    private let generator: CompatibilityGenerating
    private let store: ResultsStoring

    init(generator: CompatibilityGenerating = CompatibilityGenerator(), store: ResultsStoring = ResultsStore()) {
        self.generator = generator
        self.store = store
        self.savedResults = store.load()
    }

    var canGenerate: Bool {
        !trimmed(firstName).isEmpty && !trimmed(secondName).isEmpty
    }

    func generate() {
        guard canGenerate else { return }

        let result = generator.generate(
            firstName: trimmed(firstName),
            secondName: trimmed(secondName)
        )

        currentResult = result
    }

    func saveCurrentResult() {
        guard let currentResult else { return }

        if !savedResults.contains(currentResult) {
            savedResults.insert(currentResult, at: 0)
            store.save(savedResults)
        }
    }

    func deleteSavedResults(at offsets: IndexSet) {
        savedResults.remove(atOffsets: offsets)
        store.save(savedResults)
    }

    private func trimmed(_ value: String) -> String {
        value.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}
