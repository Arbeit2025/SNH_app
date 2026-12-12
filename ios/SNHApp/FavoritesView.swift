import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject private var favorites: FavoritesStore

    private var members: [Member] {
        favorites.favoriteMembers(from: MembersData.all)
    }

    var body: some View {
        NavigationStack {
            Group {
                if members.isEmpty {
                    ContentUnavailableView(
                        "まだ推しが登録されていません",
                        systemImage: "heart.slash",
                        description: Text(String(localized: "メンバーの詳細からハートを押すと登録できます"))
                    )
                } else {
                    List(members) { member in
                        NavigationLink {
                            MemberDetailView(member: member)
                        } label: {
                            HStack {
                                MemberRow(member: member)
                                Spacer()
                                if let days = member.daysUntilBirthday() {
                                    Text(DateText.countdown(days: days))
                                        .font(.caption.weight(.semibold))
                                        .foregroundStyle(Color.accentColor)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("推し一覧")
        }
    }
}
