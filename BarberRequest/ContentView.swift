import SwiftUI

struct Aanvraag: Identifiable {
    let id = UUID()
    let naam: String
    let tijd: String
    var status = "Nieuw"
    var keuze = ""
}

struct ContentView: View {
    @State private var aanvragen = [
        Aanvraag(naam: "Sam", tijd: "Maandag 14:00"),
        Aanvraag(naam: "Noah", tijd: "Dinsdag 16:30"),
        Aanvraag(naam: "Daan", tijd: "Vrijdag 11:00")
    ]

    var body: some View {
        List($aanvragen) { $aanvraag in
            VStack(alignment: .leading) {
                Text(aanvraag.naam).font(.headline)
                Text(aanvraag.tijd)
                if aanvraag.status == "Geaccepteerd" {
                    Text(aanvraag.status).foregroundColor(.green)
                }
                else if aanvraag.status == "Geweigerd" {
                    Text(aanvraag.status).foregroundColor(.red)
                }
                else {
                    Text(aanvraag.status)
                }
                
                if aanvraag.status == "Nieuw"{

                HStack {
                    Button("Accepteren") {
                        aanvraag.keuze = "Geaccepteerd"
                    }
                    .tint(aanvraag.keuze == "Geaccepteerd" ? .green : .primary)
                    Button("Weigeren") {
                        aanvraag.keuze = "Geweigerd"
                    }
                    .tint(aanvraag.keuze == "Geweigerd" ? .red : .primary)
                    Button("Bevestigen") {
                        aanvraag.status = aanvraag.keuze
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(aanvraag.keuze == "")
                }
                .buttonStyle(.bordered)
            }
            }
        }
    }
}
