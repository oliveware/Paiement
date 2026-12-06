
//
//  TicketCarteView.swift
//  Semantex
//
//  Created by Herve Crespel on 14/03/2026.
//

import SwiftUI
import Putex

struct TicketCarteView : View {
    @Binding var ticket:TicketCarte
    @State var détaillé = false
    var client = true
    
    init(_ ticket:Binding<TicketCarte>, _ client:Bool) {
        _ticket = ticket
    }
    
    var body: some View {
        /*VStack {
            HStack {
                Spacer()
                Text(client ? "Débit carte" : "Paiement par carte" )
                    .font(.title)
                    .foregroundColor(client ? .pink : .green)
                    .padding()
                Spacer()
                if détaillé {
                    Button(action : {détaillé = false})
                    {Image(systemName: "chevron.up")}
                } else {
                    Button(action : {détaillé = true})
                    {Image(systemName: "chevron.down")}
                }
            }.padding()
            if détaillé {*/
        ScrollView {
                HStack {
                    detail
                    VStack {
                        sanscontact.padding()
                        amount.padding()
                        //Spacer()
                        GroupBox("ticket") {
                            Text(ticket.astring(client)).padding()
                        }
                        //Spacer()
                        bottom.padding()
                    }.padding()
                }
            }
       // }
    }
    
    var detail: some View {
        VStack(alignment:.leading) {
            Form {
                TextField("technologie", text:$ticket.techno)
                TextField("nom banque", text:$ticket.nombanque)
                TextField("région", text:$ticket.orgabanque)
            }.frame(width:250)
            
            Form {
                TextField("type de carte", text:$ticket.type)
                TextField("application", text:$ticket.app)
            }.frame(width:250)
            GroupBox("date et heure") {
                DatheurePicker($ticket.dh)
            }
            if client {
                GroupBox("commerçant") {
                    TextField("enseigne", text:$ticket.enseigne)
                        .frame(width:250)
                    Form {
                        TextField("code commerçant", value:$ticket.code, format:.number)
                        TextField("code agence", value:$ticket.agence, format:.number)
                    }.frame(width:200)
                    SIRETView($ticket.siret)
                }
            }
            Form{
                TextField("numéro carte", value:$ticket.num4, format:.number)
                TextField("cryptogramme", text:$ticket.crypto)
            }.frame(width:300)
            GroupBox("collecte") {
                Form {
                    VStack(alignment: .leading) {
                        HStack {
                            TextField("TPE", value:$ticket.tpe, format:.number).frame(width:60)
                            TextField("ordre", value:$ticket.ordre, format:.number).frame(width:100)
                            TextField("fichier", value:$ticket.file, format:.number).frame(width:100)
                        }.frame(alignment: .leading)
                        HStack {
                            TextField("genre", text:$ticket.use).frame(width:70)
                            TextField("suffixe", text:$ticket.suffix).frame(width:70)
                        }.frame(alignment: .leading)
                        TextField("num auto", value:$ticket.numauto, format:.number).frame(width:250)
                    }
                }
            }
           
           
        }
    }
    
    var bottom: some View {
        VStack {
            if client {
                TextField("message", text:$ticket.thanks)
                    .frame(width:250)
            }
            TextField("numéro", value:$ticket.lastnum, format:.number)
                .frame(width:150)
        }
    }
    
    var amount: some View {
        GroupBox {
            /*MontantView($ticket.montant, "montant")
                .padding()*/
            if client {
                HStack {
                    Text("débit ")
                    Button(action:{ticket.différé = false})
                    {Text("immédiat")
                        .foregroundColor(ticket.différé ? .gray : .white)}
                    .buttonStyle(.plain)
                        
                    Button(action:{ticket.différé = true})
                    {Text("différé")
                        .foregroundColor(ticket.différé ? .white : .gray)}
                    .buttonStyle(.plain)
                }
            }
        }
    }
    
    var sanscontact: some View {
        HStack {
            Button(action:{ticket.sanscontact.toggle()})
            {Image(systemName: "wave.3.forward")}
            if ticket.sanscontact == true { Text("sans contact") }
        }
    }
}

public struct TicketCartePreview : View {
    @State var ticket = TicketCarte()
    let client :Bool
    public init(client:Bool = true) {self.client = client}
    public var body: some View {
        TicketCarteView($ticket, client).frame(width:700, height:500)
    }
    
}

#Preview ("client") {
    TicketCartePreview()
}
#Preview ("fournisseur") {
    TicketCartePreview(client:false)
}
