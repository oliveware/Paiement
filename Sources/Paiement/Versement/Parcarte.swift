//
//  Parcarte.swift
// Paiement
//
//  Created by Herve Crespel on 18/10/2026.
//
import SwiftUI



struct ParcarteView : View {
    @Binding var versement: Versement
    
    init(_ versement:Binding<Versement>) {
        _versement = versement }
    
    var débit: Bool {
        if let type = versement.operation.type {
            return type.debit
        } else { return false }
    }
    
    var body: some View {
            VStack {
                OperationBancaireView($versement.operation)
                TicketCarteView(Binding<TicketCarte> (
                    get: {versement.ticket ?? TicketCarte()},
                    set: {versement.ticket = $0}
                ), débit)
            }.frame(width:800)
    }
}
