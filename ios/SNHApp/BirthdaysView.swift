import SwiftUI

struct BirthdaysView: View {
    private var sorted: [Member] { MembersData.sortedByUpcomingBirthday() }

    var body: some View {
        NavigationStack {
            List(sorted) { member in
                NavigationLink {
                    MemberDetailView(member: member)
                } label: {
                    HStack {
                        MemberRow(member: member)
                        Spacer()
                        if let m = member.birthMonth, let d = member.birthDay,
                           let days = member.daysUntilBirthday() {
                            VStack(alignment: .trailing, spacing: 2) {
                                Text(DateText.monthDay(month: m, day: d))
                                    .font(.subheadline)
                                Text(DateText.countdown(days: days))
                                    .font(.caption.weight(.semibold))
                                    .foregroundStyle(days == 0 ? Color.pink : Color.accentColor)
                            }
                        }
                    }
                }
            }
            .navigationTitle("誕生日が近い順")
        }
    }
}
