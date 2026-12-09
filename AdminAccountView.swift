import SwiftUI
import FirebaseAuth
import FirebaseFirestore

struct AdminAccountView: View {
    @State private var showAddMatch = false
    @State private var showAddTeam = false
    @State private var email = ""
    @State private var password = ""

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 16) {
                    Text("👤").font(.system(size: 60))
                    Text("حسابي").font(.title2).bold()

                    TextField("الإيميل", text: $email).textFieldStyle(RoundedBorderTextFieldStyle()).keyboardType(.emailAddress).autocapitalization(.none)
                    SecureField("كلمة السر", text: $password).textFieldStyle(RoundedBorderTextFieldStyle())

                    Button("تسجيل الدخول") {
                        Auth.auth().signIn(withEmail: email, password: password)
                    }.padding().frame(maxWidth: .infinity).background(Color(red: 0.04, green: 0.10, blue: 0.23)).foregroundColor(.white).cornerRadius(12)

                    Button("إنشاء حساب جديد") {
                        Auth.auth().createUser(withEmail: email, password: password)
                    }.foregroundColor(.gray)

                    Divider()
                    Text("لوحة الإدارة").font(.headline)

                    Button("➕ إضافة مباراة") { showAddMatch = true }.padding().frame(maxWidth: .infinity).background(Color.white).cornerRadius(12)
                    Button("➕ إضافة فريق") { showAddTeam = true }.padding().frame(maxWidth: .infinity).background(Color.white).cornerRadius(12)

                    Button("تسجيل الخروج") { try? Auth.auth().signOut() }.foregroundColor(.red)
                }.padding()
            }
            .navigationTitle("حسابي")
            .sheet(isPresented: $showAddMatch) { AddMatchDialog() }
            .sheet(isPresented: $showAddTeam) { AddTeamDialog() }
        }
    }
}

struct AddMatchDialog: View {
    @Environment(\.dismiss) var dismiss
    @State private var home = ""; @State private var away = ""; @State private var tournament = ""; @State private var date = ""; @State private var time = ""
    var body: some View {
        NavigationView {
            Form {
                TextField("اسم الفريق المضيف", text: $home)
                TextField("اسم الفريق الضيف", text: $away)
                TextField("البطولة", text: $tournament)
                TextField("التاريخ", text: $date)
                TextField("الوقت", text: $time)
                Button("حفظ المباراة") {
                    Firestore.firestore().collection("matches").addDocument(data: ["homeTeamName": home, "awayTeamName": away, "tournamentName": tournament, "dateText": date, "timeText": time, "status": "scheduled", "homeScore": 0, "awayScore": 0, "visibility": "public"])
                    dismiss()
                }
            }.navigationTitle("إضافة مباراة").toolbar { Button("إلغاء") { dismiss() } }
        }
    }
}

struct AddTeamDialog: View {
    @Environment(\.dismiss) var dismiss
    @State private var name = ""; @State private var city = ""
    var body: some View {
        NavigationView {
            Form {
                TextField("اسم الفريق", text: $name)
                TextField("المدينة", text: $city)
                Button("حفظ الفريق") {
                    Firestore.firestore().collection("teams").addDocument(data: ["name": name, "city": city])
                    dismiss()
                }
            }.navigationTitle("إضافة فريق").toolbar { Button("إلغاء") { dismiss() } }
        }
    }
}
