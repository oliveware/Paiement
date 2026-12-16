//
//  Enespeces.swift
// Paiement
//
//  Created by Herve Crespel on 21/10/2026.
//

import SwiftUI



struct EnespecesView : View {
    @Binding var versement: Versement
    
    @State var typetrace : Typetrace
    
     init(_ versement:Binding<Versement>, _ type:Typetrace) {
        _versement = versement
         typetrace = type }
    
    var body: some View {
            VStack {
                OperationBancaireView($versement.operation, typetrace)
               // CaisseView($parcheque.cheque)
            }.frame(width:800)
    }
}
