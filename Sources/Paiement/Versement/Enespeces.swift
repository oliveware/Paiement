//
//  Enespeces.swift
// Paiement
//
//  Created by Herve Crespel on 21/10/2026.
//

import SwiftUI



struct EnespecesView : View {
    @Binding var versement: Versement

    
     init(_ versement:Binding<Versement>) {
        _versement = versement }
    
    var body: some View {
            VStack {
                OperationBancaireView($versement.operation)
               // CaisseView($parcheque.cheque)
            }.frame(width:800)
    }
}
