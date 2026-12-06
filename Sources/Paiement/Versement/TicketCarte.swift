//
//  TicketCarte.swift
//  Semantex
//
//  Created by Herve Crespel on 14/03/2026.
//
import Foundation
import Putex

struct TicketCarte : Codable {
    var dh = Datheure(Date.now)
    
    var sanscontact = true
    var techno = ""      // Technologie utilisée
    // banque
    var nombanque = ""      // nom de la banque
    var orgabanque = ""     // agence ou région
    var type = "A0000000421010"  // Identifiant du type de carte
    var app = "CB"          // Nom de l’application de la carte
    // commerçant
    var enseigne = ""       // enseigne du commerçant
    var code : Int          // code du commerçant pour sa banque
    var agence : Int        // code banque (ou guichet ?)
    var siret : SIRET       // siret du commerçant
    var thanks = ""         // message final
    // porteur
    var num4 : Int           // 4 dernier chiffres de la carte
    var crypto = ""         // Cryptogramme dynamique. en cas de litige, prouve l’authenticité de la transaction
    // fichier de télécollecte remis à la banque du commerçant
    var tpe  = 1
    var ordre = 1
    var file : Int
    var use = "C"
    var suffix = "@"
    var numauto:Int?

    var différé = true
    var annul = false
    
    var lastnum:Int?
    
    init() {
        code = 0 ; agence = 0 ; file = 0 ; num4 = 0
        siret = SIRET()
    }
    
    var entete:String {
        var string = "carte bancaire " + techno
        if sanscontact {
            string = string + "\nSANS CONTACT"
        }
        return string
    }
    
    var commerçant: String {
        return "\(enseigne)\n\(code)\n\(agence)\n\(siret.astring)"
    }
    
    var collecte: String {
        let tpe = bourre(tpe, "0", 3)
        let ordre = bourre(ordre, "0", 6)
        var string = "\(tpe) \(ordre) \(file)\n\(use)\t\(suffix)"
        if let auto = numauto {
            string = string + "\nNO AUTO: \(auto)"
        }
        return string
    }
    
    func bottom(_ client:Bool) -> String {
        var string = "TICKET \(client ? "CLIENT" : "COMMERCANT")\nA CONSERVER"
        if thanks != "" { string = string + "\n" + thanks }
        if let num = lastnum {
            string = string + "\n \(num)"
        }
        return string
    }
    
    func astring(_ client:Bool) -> String {
        return """
            \(entete)
            \(nombanque)
            \(orgabanque)
            \(type)
            \(app)
            \(dh.capstring)
            \(commerçant)
            \(bourre(num4, "X", 16))
            \(crypto)
            \(collecte)
            
            \(différé ? "CREDIT" : "DEBIT")
            \(bottom(client))
            """
    }   // MONTANT : \(Montant(montant).enchiffres)
    
    func bourre(_ nombre: Int, _ car:String, _ long:Int) -> String {
        let string = String(nombre)
        var bourrage = ""
        for _ in 0..<long - string.count {
            bourrage = bourrage + car
        }
        return bourrage + string
    }
    
}
//
//  TicketCarte.swift
//  VersementReference
//
//  Created by Herve Crespel on 18/10/2026.
//

