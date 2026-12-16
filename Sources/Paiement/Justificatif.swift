//
//  Justificatif.swift
//  Semantex
//
//  Created by Herve Crespel on 18/03/2026.
//
import Putex

public struct Justificatif: Codable {
    var label = ""
    var montant = 0
    var piece :String?
    var tiers : Head?       // émetteur du justificatif
    var contrat:String?     // id de contrat
 //   var facture:Facture?
    
    var checked: Bool {
        label.count > 7 && montant != 0
    }
}

import SwiftUI
struct JustificatifEdit: View {
    @Binding var justificatif : Justificatif
    @State private var montant:Montant
    
    init(_ justif:Binding<Justificatif>) {
        _justificatif = justif
        montant = Montant(justif.wrappedValue.montant)
    }
    
    var body: some View {
        VStack {
            Form {
                MontantView($montant, "montant")
                .onChange(of: montant.cents, {justificatif.montant = montant.cents})
            
                TextField("label", text:$justificatif.label)
            //    ContactPicker($justificatif.tiers, "tiers")

                OptionalUrl("fichier", $justificatif.piece)
            }
            
        }.frame(width: 350)
    }
}

struct JustificatifShow: View {
    var justificatif : Justificatif
    
    init(_ justif:Justificatif) {
        justificatif = justif
    }
    
    var body: some View {
        VStack{
            Text(justificatif.label)
            Text(justificatif.montant.euro)
        }
    }
}
