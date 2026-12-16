//
//  Parcarte.swift
// Paiement
//
//  Created by Herve Crespel on 18/10/2026.
//
import SwiftUI



struct ParcarteView : View {
    @Binding var versement: Versement
    
    @State var typetrace : Typetrace
    
    init(_ versement:Binding<Versement>, _ type:Typetrace) {
        _versement = versement
        typetrace = type }
    
    var body: some View {
            VStack {
                OperationBancaireView($versement.operation, typetrace)
                TicketCarteView(Binding<TicketCarte> (
                    get: {versement.ticket ?? TicketCarte()},
                    set: {versement.ticket = $0}
                    ), typetrace.debit)
            }.frame(width:800)
    }
}
