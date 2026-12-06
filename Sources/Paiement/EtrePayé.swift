//
//  Recevoir.swift
// Paiement
//
//  Created by Herve Crespel on 11/11/2026.
//

import SwiftUI
//import Putex


public struct EtrePayéView: View {
    @State private var selection: TypeVersement = .vide
    @EnvironmentObject var versement: Versement
    @Binding var cancel: Bool
    
    public init(_ cancel:Binding<Bool>) { _cancel = cancel }
    
    public var body:some View {
        VStack {
            HStack (spacing:25){
                if selection == .vide {
                    Text("Recette").font(.title2).foregroundColor(.green)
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
                PrelevementView(.PR)
            case .virement:
                VirementView(.VR)
            case .carte:
                ParcarteView(.PC)
            case .transfert:
                TransfertView(.DS)
            case .cheque:
                ParchequeView(.QR)
            case .especes:
                EnespecesView(.DE)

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

struct EtrePayéPreview: View {
    //@StateObject private var versement = Versement("123")
    
    @StateObject private var versement = Versement.empty
    @State var cancel = false
    
    var body: some View {
        EtrePayéView($cancel)
            .environmentObject(versement)

    }
}
  
#Preview {
    EtrePayéPreview().frame(width:900, height:300)
}
