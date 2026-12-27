import SwiftUI

struct Aanvraag: Identifiable {
    let id = UUID()
    let naam: String
    let tijd: String
    var status = "Nieuw"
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

                HStack {
                    Button("Accepteren") {
                        aanvraag.status = "Geaccepteerd"
                    }
                    Button("Weigeren") {
                        aanvraag.status = "Geweigerd"
                    }
                }
                .buttonStyle(.bordered)
            }
        }
    }
}
