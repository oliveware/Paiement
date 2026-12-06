//
//  ContentView.swift
//  Paiement
//
//  Created by Herve Crespel on 24/11/2026.
//

import SwiftUI

struct TestView: View {
    @StateObject private var versement = Versement("123")
    @State var débit: Bool?
    @State var cancel = true
    
    public init() {}
    
    public var body: some View {
        VStack {
            if cancel { nav } else {
                
                if let débit = débit {
                    Spacer()
                    if débit {
                        PayerView($cancel).environmentObject(versement)
                    } else {
                        EtrePayéView($cancel).environmentObject(versement)
                    }
                    Spacer()
                }
            }
        }
    }
    var nav: some View {
        HStack {
            Button("débit", action:{cancel = false ; débit = true})
                .disabled(débit == true)
            if let débit = débit {
                Spacer()
                Text( débit ? "Dépense" : "Recette")
                    .font(.title)
                    .foregroundColor(débit ? .red : .green)
                Spacer()
            }
            Button("crédit", action:{cancel = false ; débit = false})
                .disabled(débit == false)
        }.padding(20)
    }
}

#Preview {
    TestView().frame(width:900, height:400)
}
