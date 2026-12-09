import SwiftUI
import FirebaseFirestore

struct MatchesView: View {
    @State private var matches: [SportsMatch] = []
    @State private var filter = "الكل"

    var filtered: [SportsMatch] {
        if filter == "الكل" { return matches }
        if filter == "مباشر" { return matches.filter { $0.status == "live" } }
        if filter == "قادمة" { return matches.filter { $0.status == "scheduled" } }
        return matches.filter { $0.status == "finished" }
    }

    var body: some View {
        NavigationView {
            VStack {
                HStack {
                    ForEach(["الكل","مباشر","قادمة","انتهت"], id: \.self) { t in
                        Button(t) { filter = t }
                            .padding(.horizontal, 12).padding(.vertical, 8)
                            .background(filter == t ? Color(red: 0.04, green: 0.10, blue: 0.23) : Color.white)
                            .foregroundColor(filter == t ? .white : .black)
                            .cornerRadius(12)
                    }
                }.padding()

                List(filtered) { m in
                    NavigationLink(destination: MatchDetailView(match: m)) {
                        VStack(spacing: 6) {
                            Text("\(m.tournamentName) • \(m.roundLabel)").font(.caption).foregroundColor(.gray)
                            HStack {
                                Text(m.homeTeamName).bold()
                                Spacer()
                                Text("\(m.homeScore) - \(m.awayScore)").bold()
                                Spacer()
                                Text(m.awayTeamName).bold()
                            }
                            Text("\(m.dateText) • \(m.timeText) • \(m.stadium)").font(.caption)
                        }.padding(.vertical, 4)
                    }
                }
            }
            .navigationTitle("المباريات")
            .onAppear {
                Firestore.firestore().collection("matches").addSnapshotListener { s,_ in
                    matches = s?.documents.compactMap { try? $0.data(as: SportsMatch.self) } ?? []
                }
            }
        }
    }
}
