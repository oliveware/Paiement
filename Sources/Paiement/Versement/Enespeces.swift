//
//  Enespeces.swift
//  VersementReference
//
//  Created by Herve Crespel on 21/10/2026.
//

import SwiftUI



struct EnespecesView : View {
    @EnvironmentObject private var versement: Versement
    
    @State var typetrace : Typetrace
    
    init(_ type:Typetrace) { typetrace = type }
    
    var body: some View {
            VStack {
                OperationBancaireView($versement.operation, typetrace)
               // CaisseView($parcheque.cheque)
            }.frame(width:800)
    }
}
