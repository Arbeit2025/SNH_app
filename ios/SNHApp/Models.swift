import SwiftUI

/// 所属チーム
enum Team: String, CaseIterable, Identifiable, Codable {
    case sii = "Team SII"
    case nii = "Team NII"
    case hii = "Team HII"
    case x = "Team X"

    var id: String { rawValue }

    /// チームカラー（アバターやバッジの色に使用）
    var color: Color {
        switch self {
        case .sii: return Color(red: 0.45, green: 0.75, blue: 0.90)
        case .nii: return Color(red: 0.62, green: 0.47, blue: 0.75)
        case .hii: return Color(red: 0.97, green: 0.58, blue: 0.11)
        case .x:   return Color(red: 0.55, green: 0.72, blue: 0.20)
        }
    }
}

/// メンバー1人分の事実情報（いずれも公開情報で確認できる項目のみ）
struct Member: Identifiable, Equatable {
    let id: String
    /// 名前（漢字）
    let name: String
    /// ピンイン表記
    let pinyin: String
    /// 所属チーム（先頭が主所属、2つ目は兼任先）
    let teams: [Team]
    /// 期生表記（例: "5期", "BEJ48 7期"）
    let generation: String
    /// 誕生日（未確認の場合は nil）
    let birthYear: Int?
    let birthMonth: Int?
    let birthDay: Int?
    /// 出身地（未確認の場合は nil）
    let birthplace: String?
    /// 血液型（未確認の場合は nil）
    let bloodType: String?
    /// キャプテンかどうか
    let isCaptain: Bool

    init(id: String, name: String, pinyin: String, teams: [Team], generation: String,
         birthYear: Int?, birthMonth: Int?, birthDay: Int?,
         birthplace: String?, bloodType: String? = nil, isCaptain: Bool = false) {
        self.id = id
        self.name = name
        self.pinyin = pinyin
        self.teams = teams
        self.generation = generation
        self.birthYear = birthYear
        self.birthMonth = birthMonth
        self.birthDay = birthDay
        self.birthplace = birthplace
        self.bloodType = bloodType
        self.isCaptain = isCaptain
    }

    /// 主所属チーム
    var primaryTeam: Team { teams.first ?? .sii }

    /// 兼任しているかどうか
    var isConcurrent: Bool { teams.count > 1 }

    /// 誕生日の月日が揃っているか
    var hasBirthday: Bool { birthMonth != nil && birthDay != nil }

    /// 次の誕生日までの日数（誕生日当日は 0）。誕生日不明なら nil
    func daysUntilBirthday(from date: Date = Date()) -> Int? {
        guard let m = birthMonth, let d = birthDay else { return nil }
        let cal = Calendar.current
        let today = cal.startOfDay(for: date)
        var comps = cal.dateComponents([.year], from: today)
        comps.month = m
        comps.day = d
        comps.hour = 0
        comps.minute = 0
        comps.second = 0
        guard var next = cal.date(from: comps) else { return nil }
        if next < today {
            comps.year = (comps.year ?? 0) + 1
            guard let n = cal.date(from: comps) else { return nil }
            next = n
        }
        return cal.dateComponents([.day], from: today, to: next).day
    }

    /// 次の誕生日で迎える年齢（生年が分かっている場合）
    func upcomingAge(from date: Date = Date()) -> Int? {
        guard let y = birthYear, let m = birthMonth, let d = birthDay else { return nil }
        let cal = Calendar.current
        let thisYear = cal.component(.year, from: date)
        var bday = DateComponents()
        bday.year = thisYear
        bday.month = m
        bday.day = d
        guard let bdayDate = cal.date(from: bday) else { return nil }
        let today = cal.startOfDay(for: date)
        let year = bdayDate < today ? thisYear + 1 : thisYear
        return year - y
    }

    /// 誕生日が今日かどうか
    var isBirthdayToday: Bool { daysUntilBirthday() == 0 }
}

/// 名前の頭文字を使った文字ベースのアバター
struct AvatarView: View {
    let member: Member
    var size: CGFloat = 44

    var body: some View {
        ZStack {
            Circle()
                .fill(member.primaryTeam.color.gradient)
            Text(String(member.name.prefix(1)))
                .font(.system(size: size * 0.45, weight: .bold, design: .serif))
                .foregroundStyle(.white)
        }
        .frame(width: size, height: size)
    }
}
