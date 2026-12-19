//
//  Parcheque.swift
// Paiement
//
//  Created by Herve Crespel on 18/10/2026.
//

import SwiftUI



struct ParchequeView : View {
    @Binding var versement: Versement
    
    init(_ versement:Binding<Versement>) {
        _versement = versement
    }
    
    var body: some View {
            VStack {
                OperationBancaireView($versement.operation)
                ChequeView(Binding<Cheque> (
                    get: {versement.cheque ?? Cheque()},
                    set: {versement.cheque = $0}
                    ))
            }.frame(width:800)
    }
}
