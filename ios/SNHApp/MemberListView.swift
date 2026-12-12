import SwiftUI

struct MemberListView: View {
    @State private var searchText = ""

    private func filtered(_ members: [Member]) -> [Member] {
        let q = searchText.trimmingCharacters(in: .whitespaces).lowercased()
        guard !q.isEmpty else { return members }
        return members.filter {
            $0.name.lowercased().contains(q) || $0.pinyin.lowercased().contains(q)
        }
    }

    var body: some View {
        NavigationStack {
            List {
                ForEach(Team.allCases) { team in
                    let members = filtered(MembersData.members(in: team))
                    if !members.isEmpty {
                        Section {
                            ForEach(members) { member in
                                NavigationLink {
                                    MemberDetailView(member: member)
                                } label: {
                                    MemberRow(member: member)
                                }
                            }
                        } header: {
                            HStack(spacing: 6) {
                                Circle().fill(team.color).frame(width: 10, height: 10)
                                Text(team.rawValue)
                            }
                        }
                    }
                }
            }
            .navigationTitle("メンバー名鑑")
            .searchable(text: $searchText, prompt: Text(String(localized: "名前・ピンインで検索")))
        }
    }
}

struct MemberDetailView: View {
    let member: Member
    @EnvironmentObject private var favorites: FavoritesStore

    var body: some View {
        List {
            Section {
                VStack(spacing: 10) {
                    AvatarView(member: member, size: 96)
                    Text(member.name)
                        .font(.title.weight(.bold))
                    Text(member.pinyin)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Button {
                        favorites.toggle(member)
                    } label: {
                        Label {
                            Text(favorites.isFavorite(member)
                                ? String(localized: "推し登録済み")
                                : String(localized: "推しに登録"))
                        } icon: {
                            Image(systemName: favorites.isFavorite(member) ? "heart.fill" : "heart")
                        }
                        .font(.subheadline.weight(.semibold))
                    }
                    .buttonStyle(.bordered)
                    .tint(.pink)
                }
                .frame(maxWidth: .infinity)
                .listRowBackground(Color.clear)
            }

            Section {
                LabeledContent("所属") {
                    Text(member.teams.map(\.rawValue).joined(separator: " / "))
                }
                LabeledContent("期生") {
                    Text(member.generation)
                }
                LabeledContent("誕生日") {
                    if let m = member.birthMonth, let d = member.birthDay {
                        if let y = member.birthYear {
                            Text(DateText.fullDate(year: y, month: m, day: d))
                        } else {
                            Text(DateText.monthDay(month: m, day: d))
                        }
                    } else {
                        Text(String(localized: "不明"))
                            .foregroundStyle(.secondary)
                    }
                }
                if let age = member.upcomingAge() {
                    LabeledContent("次の誕生日で") {
                        Text(String(format: String(localized: "%lld歳"), age))
                    }
                }
                LabeledContent("出身地") {
                    if let place = member.birthplace {
                        Text(place)
                    } else {
                        Text(String(localized: "不明"))
                            .foregroundStyle(.secondary)
                    }
                }
                LabeledContent("血液型") {
                    if let blood = member.bloodType {
                        Text(blood)
                    } else {
                        Text(String(localized: "不明"))
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
        .navigationTitle(member.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
