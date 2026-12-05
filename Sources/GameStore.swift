import Foundation
import SwiftUI

struct SavedGame: Identifiable, Codable {
    var id = UUID()
    var title: String
    var date = Date()
}

@MainActor
final class GameStore: ObservableObject {
    @Published var games: [SavedGame] = [] {
        didSet { save() }
    }

    private let key = "qiling.savedGames"

    init() {
        guard let data = UserDefaults.standard.data(forKey: key),
              let decoded = try? JSONDecoder().decode([SavedGame].self, from: data) else { return }
        games = decoded
    }

    private func save() {
        guard let data = try? JSONEncoder().encode(games) else { return }
        UserDefaults.standard.set(data, forKey: key)
    }

    func addGame(title: String) {
        games.insert(SavedGame(title: title), at: 0)
    }

    func delete(at offsets: IndexSet) {
        games.remove(atOffsets: offsets)
    }
}
