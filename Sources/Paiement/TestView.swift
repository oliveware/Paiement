//
//  ContentView.swift
//  Paiement
//
//  Created by Herve Crespel on 24/11/2026.
//

import SwiftUI

struct VersementView: View {
    @Binding private var versement : Versement
    @State var débit: Bool?
    @State var cancel = true
    
    public init(_ versement:Binding<Versement>) {
        _versement = versement
    }
    
    public var body: some View {
        VStack {
            if cancel { nav } else {
                
                if let débit = débit {
                    Spacer()
                    if débit {
                       DepenseView($versement, $cancel)
                    } else {
                        RecetteView($versement, $cancel)
                    }
                    Spacer()
                }
            }
        } //.onChange(of: cancel, { if cancel == true {débit = nil} } )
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

struct VersementPreview: View {
    @State private var versement = Versement("123")
    @State var cancel = true
    
    var body:some View {
        VersementView($versement)
    }
}
    

#Preview {
    VersementPreview().frame(width:900, height:400)
}
