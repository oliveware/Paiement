//
//  Recevoir.swift
// Paiement
//
//  Created by Herve Crespel on 11/11/2026.
//

import SwiftUI
//import Putex


struct RecetteView: View {
    @State private var selection: TypeVersement
    @Binding var versement: Versement
    @Binding var cancel: Bool
    
    init(_ versement:Binding<Versement>, _ cancel:Binding<Bool>) {
        _versement = versement
        if let type = versement.wrappedValue.operation.type {
            selection = type.typeversement
        } else { selection = .vide }
        _cancel = cancel
    }
    
    var choix:some View {
        VStack {
            if selection == .vide {
                Text("Recette").font(.title2).foregroundColor(.green)
            }
            HStack (spacing:25){
                Spacer()
                Button(action:{
                    selection = .prelevement
                    versement.operation.type = .PR
                })
                {Label("Prélèvement", systemImage: "airport.express")}.buttonStyle(.plain)
                Button(action:{
                    selection = .virement
                    versement.operation.type = .VR
                })
                {Label("Virement", systemImage: "keyboard")}.buttonStyle(.plain)
                Button(action:{
                    selection = .carte
                    versement.operation.type = .RC
                })
                {Label("Carte", systemImage: "creditcard")}.buttonStyle(.plain)
                
                Button(action:{
                    selection = .cheque
                    versement.operation.type = .QR
                })
                { Label("Cheque", systemImage: "pencil.line")}.buttonStyle(.plain)
                Button(action:{
                    selection = .especes
                    versement.operation.type = .DE
                })
                {Label("Expèces", systemImage: "banknote")}.buttonStyle(.plain)
                Spacer()
                /*
                 Button(action:{selection = .transfert})
                 { Label("Transfert", systemImage: "arrow.left.and.right")}.buttonStyle(.plain)
                 Button(action:{selection = .bourse})
                 {Label("Bourse", systemImage: "arrow.trianglehead.2.counterclockwise")}.buttonStyle(.plain)
                 Button(action:{selection = .banque})
                 {Label("Banque", systemImage: "bolt.house")}.buttonStyle(.plain)
                 */
            }.padding()
        }
    }
    var body:some View {
        if selection == .vide {
            choix
        } else {
            VStack {
                switch selection {
                case .prelevement:
                    PrelevementView($versement)
                case .virement:
                    VirementView($versement)
                case .carte:
                    ParcarteView($versement)
                case .transfert:
                    TransfertView($versement)
                case .cheque:
                    ParchequeView($versement)
                case .especes:
                    EnespecesView($versement)
                    
                default:
                    Text("type de versement inconnu")
                }
                Spacer()
                
                if selection != .vide {
                    HStack  {
                        Button("annuler", action:{
                            selection = .vide
                        })
                        
                        if versement.checked {
                            Spacer()
                            Button("valider", action:{})
                        }
                    }.padding(.horizontal,50)
                }
            }.padding()
        }
    }
}

struct RecettePreview: View {
    @State private var versement = Versement()
    @State var cancel = false
    
    var body: some View {
        RecetteView($versement, $cancel)
    }
}
  
#Preview {
    RecettePreview().frame(width:900, height:300)
}
