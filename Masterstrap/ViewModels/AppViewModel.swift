import Foundation
import Combine

final class AppViewModel: ObservableObject {
    @Published var items: [Item] = []
    @Published var query: String = ""

    private let storageKey = "masterstrap.items"

    init() { load() }

    var filtered: [Item] {
        guard !query.isEmpty else { return items }
        return items.filter {
            $0.title.localizedCaseInsensitiveContains(query) ||
            $0.detail.localizedCaseInsensitiveContains(query)
        }
    }

    func add(title: String, detail: String) {
        items.insert(Item(title: title, detail: detail), at: 0)
        save()
    }

    func toggleFavorite(_ item: Item) {
        guard let i = items.firstIndex(where: { $0.id == item.id }) else { return }
        items[i].isFavorite.toggle()
        save()
    }

    func delete(at offsets: IndexSet, in list: [Item]) {
        let ids = offsets.map { list[$0].id }
        items.removeAll { ids.contains($0.id) }
        save()
    }

    func reset() {
        items = []
        save()
    }

    private func save() {
        if let data = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(data, forKey: storageKey)
        }
    }

    private func load() {
        if let data = UserDefaults.standard.data(forKey: storageKey),
           let decoded = try? JSONDecoder().decode([Item].self, from: data) {
            items = decoded
        }
    }
}
