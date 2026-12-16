//
//  Prelevement.swift
// Paiement
//
//  Created by Herve Crespel on 16/10/2026.
//
import SwiftUI



struct PrelevementView : View {
    @Binding var versement: Versement

    @State var typetrace : Typetrace
    
     init(_ versement:Binding<Versement>, _ type:Typetrace) {
        _versement = versement
         typetrace = type }

    var body: some View {
            VStack {
                OperationBancaireView($versement.operation, typetrace)
                MandatView(Binding<Mandat> (
                    get: {versement.mandat ?? Mandat()},
                    set: {versement.mandat = $0}
                    ), {})
            }.frame(width:800)
    }
}
