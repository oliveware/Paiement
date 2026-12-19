//
//  Bancaire.swift
// Paiement
//
//  Created by Herve Crespel on 21/10/2026.
//

//
//  Prelevement.swift
// Paiement
//
//  Created by Herve Crespel on 16/10/2026.
//
import SwiftUI


struct BancaireView : View {
    @Binding var versement: Versement
    
    @State private var initial = true
    private var typeversement = TypeVersement.banque

    
    init(_ versement:Binding<Versement>) {
        _versement = versement
    }

    var choix: some View {
        VStack {
            Text(typeversement.label).font(.title)
            HStack{
                ForEach(typeversement.traces, id:\.self) { trace in
                    Button(action:{
                        versement.operation.type = trace
                        initial = false})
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
                OperationBancaireView($versement.operation)
            }.frame(width:800)
        }
    }
}
