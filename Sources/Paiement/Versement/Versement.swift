//
//  Versement.swift
// Paiement
//
//  Created by Herve Crespel on 16/10/2026.
//

import Foundation
import Semantex
import Putex
import Combine

public final class Versement: Identifiable, ObservableObject {
    
    @MainActor public static let empty = Versement("")
    
    public var id: String = ""
    var operation = OperationBancaire()
    var ticket : TicketCarte?
    var cheque: Cheque?
    var mandat: Mandat?
    var virement: String?
    var datevaleur: JMA?
    
    
    init(_ pid:String, _ num:Int = 0) {
        id = pid + String(num)
    }
    
    
    var isNaN: Bool { id == "0" || operation.isNaN}
    var checked: Bool { id != "0" && operation.checked}
   // var depense: String {operation.depense}
   // var recette: String {operation.recette}
    func tiers(_ recette: Bool) -> String {
        operation.tiers//(recette)
    }
    
    
    var motif: String = ""//{operation?.motif.astring ?? ""}
    var objet: String {
        motif //?? "référence au paiement d’une facture"
    }
}

enum TypeVersement: Hashable {
    case prelevement, virement, carte, transfert, cheque, especes, bourse, banque, vide
    
   
    var traces: [Typetrace] {
        switch self {
        case .prelevement : return [Typetrace.PE,.PR]
        case .virement :    return [Typetrace.VE,.VR]
        case .carte :       return [Typetrace.PC,.DC,.CC,.EC,.DAB]
        case .transfert :   return [Typetrace.CS,.DS, .BT]
        case .cheque:       return [Typetrace.QP,.QR]
        case .especes:      return [Typetrace.RG,.RD,.DE]
        case .bourse:       return [Typetrace.BA,.BV]
        case .banque:       return [Typetrace.FB,.RB]
        case .vide: return []
        }
    }
    
    var label: String {
        switch self {
        case .prelevement   : return "Prélèvement"
        case .virement      : return "Virement"
        case .carte         : return "Carte"
        case .transfert     : return "Epargne"
        case .cheque        : return "Chèque"
        case .especes       : return "Espèces"
        default: return ""
        }
    }
    
    func next(_ type:Typetrace) -> Typetrace {
        var next = type
        var traces = self.traces
        traces = traces + [traces[0]]
       
        for t in 0..<traces.count {
            if traces[t] == type { next = traces[t+1] ; break }
        }
        return next
    }
}

