//
//  TestView.swift
//  Paiement
//
//  Created by Herve Crespel on 16/12/2026.
//

import SwiftUI
import Caxosca

struct TestView: View {
    @StateObject private var repo = PaiementRepository()
    @State var paiement = Paiement()
    @State var débit: Bool?
    @State var cancel = true
    @State private var isLoading = false
    @State var id:Int?
    
    public init(_ id:Int?) {
        self.id = id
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
        }.task { await load() }
    }
    private func load() async {
        if let id = id {
            isLoading = true
            defer { isLoading = false }
            
            do {
                paiement = try await repo.paiements.read(id, "P")
            } catch {
                paiement = Paiement()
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

struct TestPreview: View {
    
    @State var id : Int
    
    var body:some View {
        TestView(1)
    }
}
    

#Preview {
    TestPreview(id:1).frame(width:900, height:400)
        
}
#Preview {
    TestPreview(id:2).frame(width:900, height:400)
        
}
