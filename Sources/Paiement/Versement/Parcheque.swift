//
//  Parcheque.swift
//  VersementReference
//
//  Created by Herve Crespel on 18/10/2026.
//

import SwiftUI



struct ParchequeView : View {
    @EnvironmentObject private var versement: Versement
    
    @State var typetrace : Typetrace
    
    init(_ type:Typetrace) { typetrace = type }
    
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
