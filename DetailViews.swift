import SwiftUI

struct TeamDetailView: View {
    var team: Team
    var body: some View {
        ScrollView {
            VStack(alignment: .trailing, spacing: 12) {
                Text("🛡️").font(.system(size: 80)).frame(maxWidth: .infinity)
                Text(team.name).font(.title).bold().frame(maxWidth: .infinity, alignment: .trailing)
                Text("المدرب: \(team.coach)").frame(maxWidth: .infinity, alignment: .trailing)
                Text("الملعب: \(team.stadium)").frame(maxWidth: .infinity, alignment: .trailing)
                Text("المدينة: \(team.city) • \(team.district)").frame(maxWidth: .infinity, alignment: .trailing)
                Text("تأسس: \(team.foundedYear) • البطولات: \(team.trophies)").frame(maxWidth: .infinity, alignment: .trailing)
                Text(team.description).frame(maxWidth: .infinity, alignment: .trailing)
            }.padding()
        }.navigationTitle(team.name)
    }
}

struct PlayerDetailView: View {
    var player: Player
    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                Text("👤").font(.system(size: 80))
                Text(player.name).font(.title).bold()
                Text("#\(player.jerseyNumber) • \(player.position) • \(player.teamName)")
                HStack {
                    VStack { Text("\(player.goals)").bold().font(.title2); Text("أهداف") }
                    Spacer()
                    VStack { Text("\(player.assists)").bold().font(.title2); Text("أسيست") }
                    Spacer()
                    VStack { Text(String(format: "%.1f", player.rating)).bold().font(.title2); Text("تقييم") }
                }.padding().background(Color.white).cornerRadius(15)
                Text(player.bio).multilineTextAlignment(.trailing).frame(maxWidth: .infinity, alignment: .trailing)
                Text("مباريات: \(player.appearances) • صفراء: \(player.yellowCards) • حمراء: \(player.redCards)").font(.caption).foregroundColor(.gray)
            }.padding()
        }.navigationTitle(player.name)
    }
}

struct NewsDetailView: View {
    var article: NewsArticle
    var body: some View {
        ScrollView {
            VStack(alignment: .trailing, spacing: 12) {
                Text(article.title).font(.title3).bold().multilineTextAlignment(.trailing)
                Text("\(article.authorName) • \(article.publishedDateText)").font(.caption).foregroundColor(.gray)
                Text(article.body).multilineTextAlignment(.trailing)
            }.padding()
        }.navigationTitle("الخبر")
    }
}
