//
//  Virement.swift
// Paiement
//
//  Created by Herve Crespel on 16/10/2026.
//
import SwiftUI


struct VirementView : View {
    @Binding var versement: Versement
    
    init(_ versement:Binding<Versement>) {
        _versement = versement
    }
    
    var body: some View {
            VStack {
                OperationBancaireView($versement.operation)
            }.frame(width:800)
    }
}
