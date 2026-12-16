//
//  Virement.swift
// Paiement
//
//  Created by Herve Crespel on 16/10/2026.
//
import SwiftUI


struct VirementView : View {
    @Binding var versement: Versement

    @State var typetrace : Typetrace
    
     init(_ versement:Binding<Versement>, _ type:Typetrace) {
        _versement = versement
         typetrace = type }
    
    var body: some View {
            VStack {
                OperationBancaireView($versement.operation, typetrace)
            }.frame(width:800)
    }
}
