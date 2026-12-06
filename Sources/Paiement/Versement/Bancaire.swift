//
//  Bancaire.swift
//  VersementReference
//
//  Created by Herve Crespel on 21/10/2026.
//

//
//  Prelevement.swift
//  VersementReference
//
//  Created by Herve Crespel on 16/10/2026.
//
import SwiftUI


struct BancaireView : View {
    @EnvironmentObject private var versement: Versement
    
    @State private var initial = true
    private var typeversement = TypeVersement.banque
    @State var typetrace = Typetrace.FB

    var choix: some View {
        VStack {
            Text(typeversement.label).font(.title)
            HStack{
                ForEach(typeversement.traces, id:\.self) { trace in
                    Button(action:{typetrace = trace ; initial = false})
                    {Text(trace.label(true)).font(.title2)
                        .foregroundColor( trace.debit ? .pink : .green )}
                }
            }
        }
    }

    var body: some View {
        if initial {
            choix
        } else {
            VStack {
                OperationBancaireView($versement.operation, typetrace)
            }.frame(width:800)
        }
    }
}
