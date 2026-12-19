//
//  PaiementView.swift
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

public struct PaiementView: View {
    @StateObject private var repo = PaiementRepository()
    @State var paiement = Paiement()
    @State var débit: Bool
    @State var cancel = true
    @State private var isLoading = false
    @State var id:Int?
    
    public init(_ id:Int?, _ crédit:Bool) {
        self.id = id
        débit = !crédit
    }
    
    public var body: some View {
        VStack {
            Spacer()
            if débit {
               Payer($paiement, $cancel)
            } else {
                EtrePayé($paiement, $cancel)
            }
            Spacer()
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
}

struct PaiementPreview: View {
    
    @State var id : Int?
    var crédit = true
    
    var body:some View {
        PaiementView(id, crédit)
    }
}
    

#Preview ("crédit"){
    PaiementPreview(id:1, crédit:true).frame(width:900, height:400)
        
}
#Preview ("débit"){
    PaiementPreview(id:2, crédit:false).frame(width:900, height:400)
        
}
#Preview ("new"){
    PaiementPreview(id:nil, crédit:false).frame(width:900, height:400)
        
}
