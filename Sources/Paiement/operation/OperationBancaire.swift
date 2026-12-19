//
//  OperationBancaire.swift
// Paiement
//
//  Created by Herve Crespel on 16/10/2026.
//

import Foundation
import Semantex
import Putex

public struct OperationBancaire: Codable {
    
    public static func == (_ a:OperationBancaire, _ b:OperationBancaire) -> Bool {
        a.date == b.date && a.montant == b.montant && a.motif == b.motif
    }
    var type: Typetrace?
    var date : String
    var moncompte: String = ""
    var motif : String = ""
    var montant = 0
    var tiers: String = ""
    var comptiers: String = ""
    
    var isNaN:Bool {motif == "" && montant == 0}
    var checked: Bool { tiers != "" || comptiers != "" }
    
    var relevé: Releve?
    struct Releve: Codable {
        var date:String = ""
        var libellé:String = ""
        var montant:Int = 0     // cents
        var isNaN: Bool {libellé == ""}
        func show(_ length:Int) -> String {
            let bouchon = String(repeating:" ", count: max(0,length-libellé.count))
            return "\(date)\t\(libellé + bouchon)\t\(montant.euro)"
        }
    }
    
    var detail: String {
        date + "\t" + motif + "\t" + montant.euro
    }
    
    // transaction interbancaire qui exécute l'opération
    var tid: String?
    
    init() {
        date = JMA(Date.now).astring
    }
    
   // var isNaN:Bool {motif == "" && montant.isnul}
    //var checked:Bool {debited != nil && credited != nil}
    
    //var creditlabel:String {  credit.tiers }
   // var debitlabel:String { debit.tiers }
   /* func tiers(_ recette:Bool) -> String {
        recette ? " de " + debitlabel : " pour " + creditlabel
    }*/
        
}

enum Typetrace: String, Codable {
    case VE = "VE"
    case VR = "VR"
    case PE = "PE"
    case PR = "PR"
    case CS = "CS"
    case DS = "DS"
    case BT = "BT"
    case RG = "RG"
    case DAB = "DAB"            // ticket DAB
    case RD = "RD"
    case DE = "DE"
    case CE = "CE"
    case QP = "QP"
    case QR = "QR"
    case RC = "RC"       // ticket fournisseur
    case DC = "DC"         // ticket client
    case CC = "CC"
    case EC = "EC"       // engagement sans débit (caution)
    case BA = "BA"
    case BV = "BV"
    case FB = "FB"
    case RB = "RB"       // par la banque
    
    
    var typeversement:TypeVersement {
        switch self {
        case .VE,.VR                : .virement
        case .PE,.PR                : .prelevement
        case .RC,.CC,.DC,.EC,.DAB   : .carte
        case .CS, .DS, .BT          : .transfert
        case .QP,.QR                : .cheque
        case .RG,.RD,.DE,.CE        : .especes
        case .BA, .BV               : .bourse
        case .FB, .RB               : .banque
        }
    }
    var titre : String {
        switch self {
        case .VE : "virement émis"
        case .VR : "virement reçu"
        case .PE : "prélèvement émis"
        case .PR : "prélèvement reçu"
        case .CS : "crédit épargne"
        case .DS : "débit épargne"
        case .BT  : "transfert compte espèces"
        case .RG  : "retrait d'espèces au guichet"
        case .DAB : "retrait DAB"            // ticket DAB
        case .RD  : "retrait devise"
        case .DE : "paiement en espèces"
        case .CE : "recette espèces"
        case .QP : "paiement par chèque"
        case .QR : "recette chèque"
        case .RC : "recette carte"       // ticket fournisseur
        case .DC : "paiement par carte"         // ticket client
        case .CC : "carte créditée"
        case .EC : "carte engagée"       // engagement sans débit (caution)
        case .BA : "achat titres"
        case .BV : "vente titres"
        case .FB : "frais bancaires"
        case .RB : "remboursement"
        }
    }
   func label(_ debit:Bool) -> String {
        switch self {
        case .VE,.PE, .QP   : return "émis"
        case .VR,.PR, .QR, .CE   : return "reçu"
        case .CS, .RC       : return "crédit"
        case .DS, .DC        : return "débit"
        case .RG            : return "guichet"
        case .DAB           : return "distributeur"
        case .RD            : return "devise"
        case .BA            : return "achat"
        case .BV            : return "vente"
        case .DE            : return "dépôt"
        case .CC,.RB        : return "remboursement"
        case .FB            : return "frais"
        case .EC            : return "empreinte"
        case .BT            : return "compte espèces"
        }
    }
    
    mutating func next() {
        self = typeversement.next(self)
     }
    
    var debit:Bool {
        switch self {
        case .VE,.PE,.DS,.RG,.DAB,.QP,.DC,.FB,.EC,.BA,.RD,.DE: true
        default:false
        }
    }
    var lookup:  Lookup {
        switch self {
        case .VR,.RC, .DC,.CC,.EC,.QP,.QR,.FB,.RB : .tierseul
        case .CS,.DS,.BT,.BA,.BV: .mescomptes
        case .RD,.RG,.DAB, .DE :.caisse
        case .CE: .caissetiers
        default: .tiersetcomptes      // tiers et compte
        }
    }
}

enum Lookup {
    case mescomptes, tierseul, tiersetcomptes, caisse, caissetiers
}
