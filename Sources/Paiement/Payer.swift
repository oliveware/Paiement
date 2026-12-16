//
//  Payer.swift
//  Paiement
//
//  Created by Herve Crespel on 14/12/2026.
//

import SwiftUI

public struct Payer: View {
    @EnvironmentObject public var paiement: Paiement
    @Binding var cancel:Bool
    @State var edition = false
    
    public init(_ cancel:Binding<Bool>) {
        _cancel = cancel
        if paiement.versements.count == 0 {
            paiement.versements = [Versement()]
        }
    }
    
    public var body:some View {
        HStack {
            if edition {
                VStack {
                    JustificatifEdit($paiement.justificatif)
                    if paiement.versements.count > 1 {
                        multi
                    } else { mono }
                }
                Button(action:{edition = false})
                {Image(systemName: "checkmark")}
            } else {
                show
                Button(action:{edition = true})
                {Image(systemName: "pencil")}
            }
        }
    }
    
    var show:some View {
        VStack {
            JustificatifShow(paiement.justificatif)
        }
    }
    
    var mono:some View {
        VersementView($paiement.versements[0])
    }
    var multi:some View {
        VStack {
            ForEach ( 0..<$paiement.versements.count, id:\.self) {
                index in
                VersementView($paiement.versements[index])
            }
        }
    }
}

struct PayerPreview: View {
    
    @StateObject private var paiement = Paiement()
    @State var cancel = false
    
    var body: some View {
        Payer( $cancel)
            .environmentObject(paiement)

    }
}

#Preview {
    PayerPreview().frame(width:700, height:400)
}
