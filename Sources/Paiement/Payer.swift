//
//  Payer.swift
//  Paiement
//
//  Created by Herve Crespel on 14/12/2026.
//

import SwiftUI
import Caxosca

public struct Payer: View {
    @Binding var paiement: Paiement
    @Binding var cancel: Bool
    @State var edition : Bool
    @State var done : Bool = false
    
    public init(_ paiement:Binding<Paiement>, _ cancel:Binding<Bool>) {
        _paiement = paiement
        _cancel = cancel
        edition = !paiement.wrappedValue.minimal
    }
    
    public var body:some View {
        HStack(spacing:50) {
            if edition {
                VStack {
                    if paiement.versements.count > 1 {
                        multi
                    } else {
                        if !paiement.versements.isEmpty { mono }
                    }
                }
                Button(action:{
                    edition = false
                    Task { await enregistrer() }
                })
                {Image(systemName: "checkmark")}
            } else {
                show
                Button(action:{edition = true})
                {Image(systemName: "pencil")}
            }
        }.onAppear( perform: {if paiement.versements.isEmpty {
            paiement.versements = [Versement()]
        }})
    }
    
    var show:some View {
        VStack {
            JustificatifShow(paiement.justificatif)
        }
    }
    
    var mono:some View {
        DepenseView($paiement.versements[0], $cancel)
            .onChange(of: paiement.versements[0].operation.montant, {paiement.justificatif.montant = paiement.versements[0].operation.montant})
            .onChange(of: paiement.versements[0].operation.motif, {paiement.justificatif.label = paiement.versements[0].operation.motif})
    }
    var multi:some View {
        VStack {
            JustificatifEdit($paiement.justificatif)
            ForEach ( 0..<$paiement.versements.count, id:\.self) {
                index in
                DepenseView($paiement.versements[index], $cancel)
            }
        }
    }
    
    func enregistrer() async {
        do {
            let repo = Repository<Paiement>()
            if let id = paiement.id {
                done = try await repo.update(id, paiement, "P")
            } else {
                paiement.id = try await repo.create(paiement, "P") 
            }
        } catch {
            print( error.localizedDescription)
        }
    }
}

struct PayerPreview: View {
    @State var paiement = Paiement()
    @State var cancel = false
    
    var body: some View {
        Payer( $paiement, $cancel)
    }
}

#Preview {
    PayerPreview().frame(width:900, height:400)
}
