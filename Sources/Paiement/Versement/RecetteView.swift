//
//  Recevoir.swift
// Paiement
//
//  Created by Herve Crespel on 11/11/2026.
//

import SwiftUI
//import Putex


struct RecetteView: View {
    @State private var selection: TypeVersement = .vide
    @Binding var versement: Versement
    @Binding var cancel: Bool
    
    init(_ versement:Binding<Versement>, _ cancel:Binding<Bool>) {
        _versement = versement
        _cancel = cancel
    }
    
    var choix:some View {
        VStack {
            if selection == .vide {
                Text("Recette").font(.title2).foregroundColor(.green)
            }
            HStack (spacing:25){
                Spacer()
                Button(action:{selection = .prelevement})
                {Label("Prélèvement", systemImage: "airport.express")}.buttonStyle(.plain)
                Button(action:{selection = .virement})
                {Label("Virement", systemImage: "keyboard")}.buttonStyle(.plain)
                Button(action:{selection = .carte})
                {Label("Carte", systemImage: "creditcard")}.buttonStyle(.plain)
                
                Button(action:{selection = .cheque})
                { Label("Cheque", systemImage: "pencil.line")}.buttonStyle(.plain)
                Button(action:{selection = .especes})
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
        if versement.isNaN && selection == .vide {
            choix
        } else {
            VStack {
                switch selection {
                case .prelevement:
                    PrelevementView($versement, .PR)
                case .virement:
                    VirementView($versement, .VR)
                case .carte:
                    ParcarteView($versement, .PC)
                case .transfert:
                    TransfertView($versement, .DS)
                case .cheque:
                    ParchequeView($versement, .QR)
                case .especes:
                    EnespecesView($versement, .DE)
                    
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
