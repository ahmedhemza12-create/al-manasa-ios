import SwiftUI

struct MatchDetailView: View {
    var match: SportsMatch

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text(match.tournamentName).font(.caption).foregroundColor(.gray)
                Text(match.roundLabel).font(.headline)

                HStack {
                    VStack { Text("🛡️").font(.largeTitle); Text(match.homeTeamName).bold() }
                    Spacer()
                    VStack {
                        Text("\(match.homeScore) - \(match.awayScore)").font(.largeTitle).bold()
                        Text(match.status == "live" ? "مباشر • \(match.minuteLabel)" : match.status).foregroundColor(.red)
                    }
                    Spacer()
                    VStack { Text("🛡️").font(.largeTitle); Text(match.awayTeamName).bold() }
                }

                VStack(alignment: .trailing, spacing: 8) {
                    Text("الملعب: \(match.stadium)").frame(maxWidth: .infinity, alignment: .trailing)
                    Text("المنطقة: \(match.district)").frame(maxWidth: .infinity, alignment: .trailing)
                    Text("الحكم: \(match.refereeName)").frame(maxWidth: .infinity, alignment: .trailing)
                    Text("التاريخ: \(match.dateText) • \(match.timeText)").frame(maxWidth: .infinity, alignment: .trailing)
                }.padding().background(Color.white).cornerRadius(15)

                Button("مشاركة المباراة") {
                    let t = "\(match.homeTeamName) \(match.homeScore) - \(match.awayScore) \(match.awayTeamName)"
                    let av = UIActivityViewController(activityItems: [t], applicationActivities: nil)
                    UIApplication.shared.windows.first?.rootViewController?.present(av, animated: true)
                }
                .padding().frame(maxWidth: .infinity)
                .background(Color(red: 0.04, green: 0.10, blue: 0.23))
                .foregroundColor(.white).cornerRadius(12)
            }.padding()
        }.navigationTitle("تفاصيل المباراة")
    }
}
