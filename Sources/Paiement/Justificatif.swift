//
//  Justificatif.swift
//  Semantex
//
//  Created by Herve Crespel on 18/03/2026.
//
import Putex

public struct Justificatif: Codable {
    var label = ""
    var montant = Montant()
    var piece = ""
    var tiers : Head?
    var contrat:String?     //id de contrat
 //   var facture:Facture?
    
    var checked: Bool {
        label.count > 7 && !montant.isnul
    }
}

import SwiftUI
struct JustificatifEdit: View {
    @Binding var justificatif : Justificatif
    
    init(_ justif:Binding<Justificatif>) {
        _justificatif = justif
    }
    
    var body: some View {
        VStack {
            MontantView($justificatif.montant, "montant")
            Form {
                TextField("label", text:$justificatif.label)
            //    ContactPicker($justificatif.tiers, "tiers")

                TextField("fichier", text:$justificatif.piece)
            }
            
        }.frame(width: 350)
    }
}
