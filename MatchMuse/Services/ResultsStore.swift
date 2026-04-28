import Foundation

protocol ResultsStoring {
    func load() -> [CompatibilityResult]
    func save(_ results: [CompatibilityResult])
}

struct ResultsStore: ResultsStoring {
    private let defaults: UserDefaults
    private let key = "savedCompatibilityResults"

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    func load() -> [CompatibilityResult] {
        guard let data = defaults.data(forKey: key) else {
            return []
        }

        do {
            let decoded = try JSONDecoder().decode([CompatibilityResult].self, from: data)
            return decoded.sorted(by: { $0.createdAt > $1.createdAt })
        } catch {
            return []
        }
    }

    func save(_ results: [CompatibilityResult]) {
        do {
            let data = try JSONEncoder().encode(results)
            defaults.set(data, forKey: key)
        } catch {
            // Silent fallback keeps UI resilient in production.
        }
    }
}
