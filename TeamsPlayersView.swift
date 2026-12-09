import SwiftUI
import FirebaseFirestore

struct TeamsPlayersView: View {
    @State private var teams: [Team] = []
    @State private var players: [Player] = []
    @State private var showTeams = true
    @State private var search = ""

    var filteredTeams: [Team] {
        search.isEmpty ? teams : teams.filter { $0.name.contains(search) }
    }
    var filteredPlayers: [Player] {
        search.isEmpty ? players : players.filter { $0.name.contains(search) }
    }

    var body: some View {
        NavigationView {
            VStack {
                TextField("ابحث عن فريق أو لاعب...", text: $search)
                    .textFieldStyle(RoundedBorderTextFieldStyle()).padding(.horizontal)

                Picker("", selection: $showTeams) {
                    Text("الفرق").tag(true)
                    Text("اللاعبين").tag(false)
                }.pickerStyle(SegmentedPickerStyle()).padding()

                if showTeams {
                    List(filteredTeams) { t in
                        NavigationLink(destination: TeamDetailView(team: t)) {
                            HStack {
                                Text("🛡️").font(.title2)
                                VStack(alignment: .leading) {
                                    Text(t.name).bold()
                                    Text("\(t.city) • \(t.leagueName)").font(.caption).foregroundColor(.gray)
                                }
                            }
                        }
                    }
                } else {
                    List(filteredPlayers) { p in
                        NavigationLink(destination: PlayerDetailView(player: p)) {
                            HStack {
                                Text("👤").font(.title2)
                                VStack(alignment: .leading) {
                                    Text(p.name).bold()
                                    Text("\(p.teamName) • \(p.position) • #\(p.jerseyNumber)").font(.caption).foregroundColor(.gray)
                                }
                                Spacer()
                                Text("\(p.goals) هدف").font(.caption).bold()
                            }
                        }
                    }
                }
            }
            .navigationTitle("الفرق واللاعبين")
            .onAppear {
                Firestore.firestore().collection("teams").addSnapshotListener { s,_ in
                    teams = s?.documents.compactMap { try? $0.data(as: Team.self) } ?? []
                }
                Firestore.firestore().collection("players").addSnapshotListener { s,_ in
                    players = s?.documents.compactMap { try? $0.data(as: Player.self) } ?? []
                }
            }
        }
    }
}
