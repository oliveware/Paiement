//
//  Parcheque.swift
// Paiement
//
//  Created by Herve Crespel on 18/10/2026.
//

import SwiftUI



struct ParchequeView : View {
    @Binding var versement: Versement
    
    @State var typetrace : Typetrace
    
     init(_ versement:Binding<Versement>, _ type:Typetrace) {
        _versement = versement
         typetrace = type }
    
    var body: some View {
            VStack {
                OperationBancaireView($versement.operation, typetrace)
                ChequeView(Binding<Cheque> (
                    get: {versement.cheque ?? Cheque()},
                    set: {versement.cheque = $0}
                    ))
            }.frame(width:800)
    }
}
