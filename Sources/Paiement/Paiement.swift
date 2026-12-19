//
//  Peiement.swift
//
//
//  Created by Herve Crespel on 11/03/2024.
//

import Foundation
import Caxosca
import Putex

// un paiement règle une facture de un ou plusieurs achats
// il est constitué de un ou plusieurs versements.
public struct Paiement : Identifiable, Codable {
 //   public static var prompt = "paiement"
    
    public static func find(_ id:String) async -> Paiement {
        var found:Paiement?
        let action = await ActionSecrete("V", key:id, type:"P")
        let data = await action.traiter("cle123")
        found = try! JSONDecoder().decode(Paiement.self, from: Data(from:data.s as! Decoder))

        if let paiement = found {
            return paiement
        } else {
            return Paiement()
        }
    }
    
    public var id: String?
    var justificatif : Justificatif
    // le motif est dans je justificatif ou dans le premier versement
    public var motif: String {
        if versements.count == 1 {
            versements[0].motif
        } else {
            justificatif.label
        }
    }
    // client pour une recette, fournisseur pour une dépense
    public func tiers(_ recette:Bool) -> String {
        if versements.count == 1 {
            versements[0].tiers(recette)
        } else {
            justificatif.tiers?.label ?? ""
        }
    }
   // var modalité:ModalitePaiement?
    var versements: [Versement] = []
   // var num = 0
    //var modele : Versement?
    
    public init(_ facture:Justificatif? = nil){
      //  let code = Coderef.newcode(.payment)
      //  id = code
        justificatif = facture ?? Justificatif()
    }
    
  /*  func setmono(_ recette:Bool) {
        let operation = versements[0].operation
            justificatif.montant = operation.montant
            justificatif.label = operation.motif
            if recette {
                justificatif.tiers = operation.debitlabel
            } else {
                justificatif.tiers = operation.creditlabel
            }
            versements[0].setoperation(operation)
    }*/
    
    var extensible:Bool {
        var engagé = 0
        for versement in versements {
            let operation = versement.operation
            engagé += operation.montant
        }
        return engagé < justificatif.montant
    }

    mutating func add() {
        versements.append(Versement())
    }
    mutating func delete(_ versement:Versement) {
        var new : [Versement] = []
        //var deleted : Versement?
        for i in 0..<versements.count {
            let old = versements[i]
            if !( old == versement) {
                new.append(old)
            }
        }
        versements = new
    }
    
    var restedû:(impayé:Int, engagé:Int) {
        let nbv = versements.count
        var payé = 0
        var engagé = 0
            if nbv > 0 {
                for i in 0..<nbv {
                    let operation = versements[i].operation
                    if JMA(operation.date) > JMA(Date.now) {
                            engagé += operation.montant
                        } else {
                            payé += operation.montant
                        }
                    
                }
            }
        return (impayé: justificatif.montant - payé - engagé, engagé:engagé)
        
    }
    var partiel: Bool {restedû.impayé > 0}
    var payé: Bool { restedû.impayé <= 0 && restedû.engagé <= 0}
    var statut:String {
        if payé { return "payé" } else {
            if partiel { return "paiement attendu" } else {
                return restedû.engagé > 0 ? "" : "impayé"
            }
        }
    }
    
    public func détail(_ recette:Bool) -> String {
        let payé = versements
        if payé.count == 0 {
            return "aucun paiement"
        } else {
            var desc = ""
            for i in 0..<payé.count {
                let operation = payé[i].operation
                if i > 0 { desc += "\n " }
                desc +=  operation.detail
            }
            return desc
        }
    }
    public var reçu : String {détail(true)}
}
