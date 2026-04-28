import Foundation

struct CompatibilityResult: Identifiable, Codable, Hashable {
    let id: UUID
    let firstName: String
    let secondName: String
    let score: Int
    let message: String
    let createdAt: Date

    init(
        id: UUID = UUID(),
        firstName: String,
        secondName: String,
        score: Int,
        message: String,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.firstName = firstName
        self.secondName = secondName
        self.score = score
        self.message = message
        self.createdAt = createdAt
    }

    var pairTitle: String {
        "\(firstName) ❤️ \(secondName)"
    }

    var shareText: String {
        "\(pairTitle) scored \(score)% compatibility! \(message)\n\nFor entertainment purposes only."
    }
}
