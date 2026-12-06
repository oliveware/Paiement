//
//  Payer.swift
// Paiement
//
//  Created by Herve Crespel on 11/11/2026.
//

import SwiftUI
import Putex


public struct PayerView: View {
    @State private var selection: TypeVersement = .vide
    
    public init() {}
    
    public var body:some View {
        VStack {
            HStack (spacing:25){
             //   Text("Dépense").font(.title2).foregroundColor(.red)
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
                PrelevementView(.PE)
            case .virement:
                VirementView(.VE)
            case .carte:
                ParcarteView(.DC)
            case .transfert:
                TransfertView(.DS)
            case .cheque:
                ParchequeView(.QP)
            case .especes:
                EnespecesView(.CE)
            case .banque:
                BancaireView()
            case .bourse:
                BourseView()
            default:
                Text("")
            }
        }
    }
}

struct PayerPreview: View {
    @StateObject private var versement = Versement("123")

    
    var body: some View {
        PayerView()
            .environmentObject(versement)

    }
}
  
#Preview {
    PayerPreview().frame(width:900, height:300)
}
