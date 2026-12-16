//
//  Transfert.swift
// Paiement
//
//  Created by Herve Crespel on 17/10/2026.
//
import SwiftUI
import Putex

struct TransfertView : View {
    @Binding var versement: Versement
    
    @State var typetrace = Typetrace.CS

     init(_ versement:Binding<Versement>, _ type:Typetrace) {
        _versement = versement
         typetrace = type }
    
    var body: some View {
            VStack {
                OperationBancaireView($versement.operation, typetrace)
                JMAPicker(Binding<JMA> (
                    get: {versement.datevaleur ?? JMA(Date.now)},
                    set: {versement.datevaleur = $0}
                    ), "date de valeur", {})
            }.frame(width:800)
    }
}
