import SwiftUI
import FirebaseFirestore

struct StandingsView: View {
    @State private var tournaments: [Tournament] = []
    @State private var standings: [StandingEntry] = []
    @State private var selected = ""

    var filtered: [StandingEntry] {
        selected.isEmpty ? standings : standings.filter { $0.tournamentName == selected }.sorted { $0.rank < $1.rank }
    }

    var body: some View {
        NavigationView {
            VStack {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        ForEach(tournaments) { t in
                            Button(t.name) { selected = t.name }
                                .padding(.horizontal, 12).padding(.vertical, 8)
                                .background(selected == t.name ? Color(red: 0.04, green: 0.10, blue: 0.23) : Color.white)
                                .foregroundColor(selected == t.name ? .white : .black)
                                .cornerRadius(12)
                        }
                    }.padding(.horizontal)
                }

                List(filtered) { s in
                    HStack {
                        Text("\(s.rank)").bold().frame(width: 30)
                        Text(s.teamName).bold()
                        Spacer()
                        Text("\(s.played)").frame(width: 25)
                        Text("\(s.won)").frame(width: 25)
                        Text("\(s.drawn)").frame(width: 25)
                        Text("\(s.lost)").frame(width: 25)
                        Text("\(s.points)").bold().frame(width: 30)
                    }
                }
                Text("لعب • فوز • تعادل • خسارة • نقاط").font(.caption).foregroundColor(.gray)
            }
            .navigationTitle("البطولات والترتيب")
            .onAppear {
                Firestore.firestore().collection("tournaments").addSnapshotListener { s,_ in
                    tournaments = s?.documents.compactMap { try? $0.data(as: Tournament.self) } ?? []
                    if selected.isEmpty { selected = tournaments.first?.name ?? "" }
                }
                Firestore.firestore().collection("standings").addSnapshotListener { s,_ in
                    standings = s?.documents.compactMap { try? $0.data(as: StandingEntry.self) } ?? []
                }
            }
        }
    }
}
