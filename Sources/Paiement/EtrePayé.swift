//
//  EtrePayé.swift
//  Paiement
//
//  Created by Herve Crespel on 14/12/2026.
//

import SwiftUI

public struct EtrePayé: View {
    @EnvironmentObject var paiement: Paiement
    @Binding var cancel:Bool
    @State var edition = false
    
    public init(_ cancel:Binding<Bool>) {
        _cancel = cancel
    }
    
    public var body:some View {
        VStack {
            if edition {
                JustificatifEdit($paiement.justificatif)
                if paiement.versements.count > 1 {
                    multi
                } else { mono }
            } else {
                show
            }
        }
    }
    
    var show:some View {
        VStack {
            JustificatifShow(paiement.justificatif)
        }
    }
    
    var mono:some View {
        VStack {
            
        }
    }
    var multi:some View {
        VStack {
            
        }
    }
}

struct EtrePayéPreview: View {
    
    @StateObject private var paiement = Paiement()
    @State var cancel = false
    
    var body: some View {
        EtrePayé( $cancel)
            .environmentObject(paiement)

    }
}
