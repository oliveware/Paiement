//
//  Prelevement.swift
// Paiement
//
//  Created by Herve Crespel on 16/10/2026.
//
import SwiftUI



struct PrelevementView : View {
    @Binding var versement: Versement
    
    init(_ versement:Binding<Versement>) {
        _versement = versement
    }

    var body: some View {
            VStack {
                OperationBancaireView($versement.operation)
                MandatView(Binding<Mandat> (
                    get: {versement.mandat ?? Mandat()},
                    set: {versement.mandat = $0}
                    ), {})
            }.frame(width:800)
    }
}
