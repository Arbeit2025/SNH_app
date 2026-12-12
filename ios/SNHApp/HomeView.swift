import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var favorites: FavoritesStore
    @State private var showSettings = false

    private var todayMembers: [Member] { MembersData.birthdayToday() }
    private var oshiNext: Member? {
        favorites.favoriteMembers(from: MembersData.all)
            .filter { $0.hasBirthday }
            .min { ($0.daysUntilBirthday() ?? .max) < ($1.daysUntilBirthday() ?? .max) }
    }

    var body: some View {
        NavigationStack {
            List {
                Section("今日が誕生日のメンバー") {
                    if todayMembers.isEmpty {
                        Text(String(localized: "今日誕生日のメンバーはいません"))
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(todayMembers) { member in
                            NavigationLink {
                                MemberDetailView(member: member)
                            } label: {
                                MemberRow(member: member)
                            }
                        }
                    }
                }

                Section("推しの次の誕生日") {
                    if let member = oshiNext, let days = member.daysUntilBirthday() {
                        NavigationLink {
                            MemberDetailView(member: member)
                        } label: {
                            HStack {
                                MemberRow(member: member)
                                Spacer()
                                Text(DateText.countdown(days: days))
                                    .font(.subheadline.weight(.semibold))
                                    .foregroundStyle(Color.accentColor)
                            }
                        }
                    } else {
                        Text(String(localized: "推しを登録すると、ここに次の誕生日が表示されます"))
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("ホーム")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showSettings = true
                    } label: {
                        Image(systemName: "gearshape")
                    }
                    .accessibilityLabel("設定")
                }
            }
            .sheet(isPresented: $showSettings) {
                LanguageSettingsView()
            }
        }
    }
}

/// メンバー1行分の共通表示
struct MemberRow: View {
    let member: Member

    var body: some View {
        HStack(spacing: 12) {
            AvatarView(member: member)
            VStack(alignment: .leading, spacing: 2) {
                HStack(spacing: 6) {
                    Text(member.name)
                        .font(.body.weight(.semibold))
                    if member.isCaptain {
                        Text(String(localized: "キャプテン"))
                            .font(.caption2.weight(.bold))
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(member.primaryTeam.color.opacity(0.25), in: Capsule())
                    }
                    if member.isConcurrent {
                        Text(String(localized: "兼任"))
                            .font(.caption2.weight(.bold))
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(Color.secondary.opacity(0.2), in: Capsule())
                    }
                }
                Text(member.pinyin)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}
