import Foundation

protocol CompatibilityGenerating {
    func generate(firstName: String, secondName: String) -> CompatibilityResult
}

struct CompatibilityGenerator: CompatibilityGenerating {
    func generate(firstName: String, secondName: String) -> CompatibilityResult {
        let score = Int.random(in: 1...100)
        let message = explanation(for: score)
        return CompatibilityResult(
            firstName: firstName,
            secondName: secondName,
            score: score,
            message: message
        )
    }

    private func explanation(for score: Int) -> String {
        switch score {
        case 0...20:
            return "A cosmic wildcard pairing. Keep it playful and expect surprises."
        case 21...40:
            return "A spark is there, but this duo may need extra charm and patience."
        case 41...60:
            return "A balanced vibe with room to grow into a sweet connection."
        case 61...80:
            return "Great chemistry energy. This pairing feels warm, fun, and promising."
        default:
            return "Star-level match magic! The universe is cheering this duo on."
        }
    }
}
