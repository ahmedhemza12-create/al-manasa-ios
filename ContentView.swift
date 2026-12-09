import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView().tabItem { Label("الرئيسية", systemImage: "house.fill") }
            MatchesView().tabItem { Label("المباريات", systemImage: "sportscourt.fill") }
            TeamsPlayersView().tabItem { Label("الفرق", systemImage: "person.3.fill") }
            StandingsView().tabItem { Label("الترتيب", systemImage: "trophy.fill") }
            AdminAccountView().tabItem { Label("حسابي", systemImage: "person.circle.fill") }
        }
    }
}
