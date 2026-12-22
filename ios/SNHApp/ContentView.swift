import SwiftUI

struct ContentView: View {
    /// "auto" / "ja" / "zh-Hans"
    @AppStorage("appLanguage") private var appLanguage = "auto"

    private var locale: Locale {
        switch appLanguage {
        case "ja": return Locale(identifier: "ja")
        case "zh-Hans": return Locale(identifier: "zh-Hans")
        default: return Locale.autoupdatingCurrent
        }
    }

    var body: some View {
        TabView {
            HomeView()
                .tabItem { Label("ホーム", systemImage: "house.fill") }
            MemberListView()
                .tabItem { Label("名鑑", systemImage: "person.3.fill") }
            BirthdaysView()
                .tabItem { Label("誕生日", systemImage: "birthday.cake.fill") }
            LearningView()
                .tabItem { Label("学ぶ", systemImage: "book.fill") }
            FavoritesView()
                .tabItem { Label("推し", systemImage: "heart.fill") }
        }
        .environment(\.locale, locale)
        .id(appLanguage)
    }
}

/// 言語設定シート（日本語／簡体中国語／端末まかせ）
struct LanguageSettingsView: View {
    @AppStorage("appLanguage") private var appLanguage = "auto"
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                Section("言語") {
                    Picker("言語", selection: $appLanguage) {
                        Text(String(localized: "おまかせ（端末の設定）")).tag("auto")
                        Text("日本語").tag("ja")
                        Text("简体中文").tag("zh-Hans")
                    }
                    .pickerStyle(.inline)
                    .labelsHidden()
                }
                Section("アプリ情報") {
                    Text(String(localized: "非公式のファンアプリです。運営団体とは関係ありません。"))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                    Link("プライバシーポリシー", destination: URL(string: "https://app-pages.onrender.com/privacy-snh.html")!)
                    Link("サポート", destination: URL(string: "https://app-pages.onrender.com/support-snh.html")!)
                }
            }
            .navigationTitle("設定")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("閉じる") { dismiss() }
                }
            }
        }
    }
}

/// 日付表示のヘルパー
enum DateText {
    static func monthDay(month: Int, day: Int) -> String {
        String(format: String(localized: "%lld月%lld日"), month, day)
    }

    static func fullDate(year: Int, month: Int, day: Int) -> String {
        String(format: String(localized: "%lld年%lld月%lld日"), year, month, day)
    }

    static func countdown(days: Int) -> String {
        if days == 0 { return String(localized: "今日！") }
        return String(format: String(localized: "あと%lld日"), days)
    }
}
