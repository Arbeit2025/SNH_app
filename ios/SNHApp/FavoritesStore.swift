import Foundation

/// 推し（お気に入り）登録を端末内に保存するストア
final class FavoritesStore: ObservableObject {
    @Published private(set) var favoriteIDs: [String] = [] {
        didSet { save() }
    }

    private let key = "favoriteMemberIDs"

    init() {
        if let saved = UserDefaults.standard.stringArray(forKey: key) {
            favoriteIDs = saved
        }
    }

    func isFavorite(_ member: Member) -> Bool {
        favoriteIDs.contains(member.id)
    }

    func toggle(_ member: Member) {
        if let idx = favoriteIDs.firstIndex(of: member.id) {
            favoriteIDs.remove(at: idx)
        } else {
            favoriteIDs.append(member.id)
        }
    }

    /// 登録順を保ったままメンバー本体を返す
    func favoriteMembers(from all: [Member]) -> [Member] {
        favoriteIDs.compactMap { id in all.first { $0.id == id } }
    }

    private func save() {
        UserDefaults.standard.set(favoriteIDs, forKey: key)
    }
}
