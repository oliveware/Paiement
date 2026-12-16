//
//  Payer.swift
// Paiement
//
//  Created by Herve Crespel on 11/11/2026.
//

import SwiftUI
import Putex


struct DepenseView: View {
    @State private var selection: TypeVersement = .vide
    @Binding var versement: Versement
    @Binding var cancel: Bool
    
    init(_ versement:Binding<Versement>, _ cancel:Binding<Bool>) {
        _versement = versement
        _cancel = cancel
    }
    
    var body:some View {
        VStack {
            HStack (spacing:25){
                if selection == .vide {
                    Text("Dépense").font(.title2).foregroundColor(.red)
                }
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
            switch selection {
            case .prelevement:
                PrelevementView($versement, .PE)
            case .virement:
                VirementView($versement, .VE)
            case .carte:
                ParcarteView($versement, .DC)
            case .transfert:
                TransfertView($versement, .DS)
            case .cheque:
                ParchequeView($versement, .QP)
            case .especes:
                EnespecesView($versement, .CE)
            case .banque:
                BancaireView($versement)
            case .bourse:
                BourseView($versement)
            default:
                Text("")
            }
            if selection != .vide {
                HStack  {
                    Button("annuler", action:{
                        selection = .vide
                        cancel = true
                    })
                    
                    if versement.checked {
                        Spacer()
                        Button("valider", action:{})
                    }
                }.padding(.horizontal,50)
                .padding(.vertical, 20)
            }
        }.padding()
    }
}

struct DepensePreview: View {
    @State private var versement = Versement.empty
    @State var cancel = false
    
    var body: some View {
        DepenseView($versement, $cancel)
    }
}
  
#Preview {
    DepensePreview().frame(width:900, height:300)
}
