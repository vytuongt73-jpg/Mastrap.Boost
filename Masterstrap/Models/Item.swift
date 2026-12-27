import Foundation

struct Item: Identifiable, Codable, Hashable {
    let id: UUID
    var title: String
    var detail: String
    var isFavorite: Bool

    init(id: UUID = UUID(), title: String, detail: String = "", isFavorite: Bool = false) {
        self.id = id
        self.title = title
        self.detail = detail
        self.isFavorite = isFavorite
    }
}
