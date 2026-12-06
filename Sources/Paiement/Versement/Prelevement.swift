//
//  Prelevement.swift
//  VersementReference
//
//  Created by Herve Crespel on 16/10/2026.
//
import SwiftUI



struct PrelevementView : View {
    @EnvironmentObject private var versement: Versement

    @State var typetrace : Typetrace
    
    init(_ type:Typetrace) { typetrace = type }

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
