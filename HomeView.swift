import SwiftUI
import FirebaseFirestore

struct HomeView: View {
    @State private var matches: [SportsMatch] = []
    @State private var news: [NewsArticle] = []

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .trailing, spacing: 16) {
                    VStack(alignment: .trailing) {
                        Text("MS").font(.system(size: 48, weight: .light))
                        Text("منصة أبي صخير الرياضية").font(.title3).bold()
                        Text("AL-MANASA SPORTS").font(.caption).foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity, alignment: .trailing)
                    .padding()
                    .background(Color(red: 0.04, green: 0.10, blue: 0.23))
                    .foregroundColor(.white)
                    .cornerRadius(20)

                    Text("مباريات اليوم").font(.headline)
                    ForEach(matches) { m in
                        NavigationLink(destination: MatchDetailView(match: m)) {
                            VStack(spacing: 6) {
                                Text("\(m.tournamentName) • \(m.roundLabel)").font(.caption).foregroundColor(.gray)
                                HStack {
                                    Text(m.homeTeamName).bold()
                                    Spacer()
                                    Text("\(m.homeScore) - \(m.awayScore)").font(.title3).bold()
                                    Spacer()
                                    Text(m.awayTeamName).bold()
                                }
                                Text("\(m.dateText) • \(m.timeText) • \(m.stadium)").font(.caption)
                                Text(m.status == "live" ? "مباشر • \(m.minuteLabel)" : m.status).font(.caption).foregroundColor(m.status == "live" ? .red : .gray)
                            }.padding().background(Color.white).cornerRadius(15).shadow(radius: 2)
                        }.buttonStyle(PlainButtonStyle())
                    }

                    Text("آخر الأخبار").font(.headline)
                    ForEach(news) { n in
                        NavigationLink(destination: NewsDetailView(article: n)) {
                            VStack(alignment: .trailing, spacing: 6) {
                                Text(n.title).bold().multilineTextAlignment(.trailing)
                                Text(n.summary).font(.subheadline).foregroundColor(.gray).multilineTextAlignment(.trailing)
                                Text(n.publishedDateText).font(.caption).foregroundColor(.gray)
                            }.frame(maxWidth: .infinity, alignment: .trailing).padding().background(Color.white).cornerRadius(15)
                        }.buttonStyle(PlainButtonStyle())
                    }
                }.padding()
            }.navigationTitle("الرئيسية")
            .onAppear {
                Firestore.firestore().collection("matches").whereField("visibility", isEqualTo: "public").addSnapshotListener { s,_ in
                    matches = s?.documents.compactMap{ try? $0.data(as: SportsMatch.self) } ?? []
                }
                Firestore.firestore().collection("news").addSnapshotListener { s,_ in
                    news = s?.documents.compactMap{ try? $0.data(as: NewsArticle.self) } ?? []
                }
            }
        }
    }
}
