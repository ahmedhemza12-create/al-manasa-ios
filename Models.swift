import Foundation
import FirebaseFirestore

struct SportsMatch: Identifiable, Codable {
    @DocumentID var id: String?
    var tournamentId: String = ""
    var tournamentName: String = ""
    var homeTeamId: String = ""
    var homeTeamName: String = ""
    var awayTeamId: String = ""
    var awayTeamName: String = ""
    var stadium: String = ""
    var district: String = ""
    var refereeName: String = ""
    var dateText: String = ""
    var timeText: String = ""
    var roundLabel: String = ""
    var status: String = "scheduled"
    var homeScore: Int = 0
    var awayScore: Int = 0
    var minuteLabel: String = ""
    var visibility: String = "public"
}

struct Team: Identifiable, Codable {
    @DocumentID var id: String?
    var name: String = ""
    var shortName: String = ""
    var city: String = ""
    var district: String = ""
    var leagueName: String = ""
    var stadium: String = ""
    var coach: String = ""
    var foundedYear: Int = 0
    var trophies: Int = 0
    var primaryColorHex: String = "#0A1A3A"
    var description: String = ""
    var popular: Bool = false
}

struct Player: Identifiable, Codable {
    @DocumentID var id: String?
    var name: String = ""
    var teamId: String = ""
    var teamName: String = ""
    var position: String = ""
    var jerseyNumber: Int = 0
    var nationality: String = ""
    var age: Int = 0
    var appearances: Int = 0
    var goals: Int = 0
    var assists: Int = 0
    var yellowCards: Int = 0
    var redCards: Int = 0
    var rating: Double = 0
    var bio: String = ""
}
