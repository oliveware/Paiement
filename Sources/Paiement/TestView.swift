//
//  TestView.swift
//  Paiement
//
//  Created by Herve Crespel on 16/12/2026.
//

import SwiftUI

struct TestView: View {
    @Binding var paiement: Paiement
    @State var débit: Bool?
    @State var cancel = true
    
    public init(_ paiement:Binding<Paiement>) {
        _paiement = paiement
    }
    
    public var body: some View {
        VStack {
            if cancel { nav } else {
                
                if let débit = débit {
                    Spacer()
                    if débit {
                       Payer($paiement, $cancel)
                           
                    } else {
                        EtrePayé($paiement, $cancel)
                           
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

struct TestPreview: View {
    @State var paiement = Paiement()
    @State var cancel = true
    
    var body:some View {
        TestView($paiement)
    }
}
    

#Preview {
    TestPreview().frame(width:900, height:400)
        
}
