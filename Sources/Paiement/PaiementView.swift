//
//  TestView.swift
//  Paiement
//
//  Created by Herve Crespel on 16/12/2026.
//

import SwiftUI
import Caxosca

@MainActor
final class PaiementRepository: ObservableObject {
    var paiements: Repository<Paiement>
    
    init() {
        paiements = Repository<Paiement>()
    }
}

struct PaiementView: View {
    @StateObject private var repo = PaiementRepository()
    @State var paiement = Paiement()
    @State var débit: Bool?
    @State var cancel = true
    @State private var isLoading = false
    @State var id:String
    
    public init(_ id:String) {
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
        isLoading = true
        defer { isLoading = false }
        
        do {
            paiement = try await repo.paiements.read(id, "P")
        } catch {
           paiement = Paiement()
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
    
    @State var cancel = true
    
    var body:some View {
        PaiementView("1")
    }
}
    

#Preview {
    PaiementPreview().frame(width:900, height:400)
        
}
#Preview {
    PaiementPreview().frame(width:900, height:400)
        
}
