//
//  Payer.swift
//  Paiement
//
//  Created by Herve Crespel on 14/12/2026.
//

import SwiftUI

public struct Payer: View {
    @EnvironmentObject var paiement: Paiement
    @Binding var cancel:Bool
    @State var edition = false
    
    public init(_ cancel:Binding<Bool>) {
        _cancel = cancel
    }
    
    public var body:some View {
        HStack(spacing:50) {
            if edition {
                VStack {
                    JustificatifEdit($paiement.justificatif)
                    if paiement.versements.count > 1 {
                        multi
                    } else {
                        if !paiement.versements.isEmpty { mono }
                    }
                }
                Button(action:{edition = false})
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
    }
    var multi:some View {
        VStack {
            ForEach ( 0..<$paiement.versements.count, id:\.self) {
                index in
                DepenseView($paiement.versements[index], $cancel)
            }
        }
    }
}

struct PayerPreview: View {
    
    @State var cancel = false
    
    var body: some View {
        Payer( $cancel)
            .environmentObject(Paiement())

    }
}

#Preview {
    PayerPreview().frame(width:800, height:400)
}
