//
//  Virement.swift
//  VersementReference
//
//  Created by Herve Crespel on 16/10/2026.
//
import SwiftUI


struct VirementView : View {
    @EnvironmentObject private var versement: Versement

    @State var typetrace : Typetrace
    
    init(_ type:Typetrace) { typetrace = type }
    
    var body: some View {
            VStack {
                OperationBancaireView($versement.operation, typetrace)
            }.frame(width:800)
    }
}
