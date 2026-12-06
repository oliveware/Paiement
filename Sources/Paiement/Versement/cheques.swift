//
//  cheques.swift
//  Semantex
//
//  Created by Herve Crespel on 20/10/2024.
//
import SwiftUI
import Putex
import Taxionomy

struct Cheque : Codable {
    var emission:JMA
    var remise:JMA?
    var débit:JMA?
    var numéro:Int
    var compte:Domiciliation?   // pour un cheque reçu
    
    init(_ num:Int = 0, _ date:JMA = JMA(Date.now)) {
        emission = date
        numéro = num
    }
    
    mutating func affecte(_ id:String) {
      //  versementid = id
    }
}

struct Domiciliation: Codable {
    var banque: String      //nom de la banque
    var agence: String      //nom de l'agence
    var adresse: String     //adresse de la banque
    var compte:String       //numéro du compte
}

struct Chequier: Codable {
    var begin:Int
    var end:Int
    var reception: JMA
    var next: Int
    
    init (_ first:Int, _ nbcheques: Int, _ date: JMA) {
        begin = first
        end = first + nbcheques
        reception = date
        next = first
    }
    
    mutating func tirer(_ date:JMA) -> Cheque {
        let cheque = Cheque(next, date)
        next += 1
        return cheque
    }

}

public struct Chequiers: Codable {
    public static func creaction(_ action:@escaping () -> Void)  ->  ActionToConfirm { ActionToConfirm(
        "Gérer des chéquiers",
        "confirmer sa création",
        "confirmer",
        action
        )
    }
  /*  static let mot = Mot("chéquier", "chéquiers")
    public var count: String {
        Chequiers.mot[encours.count]
    }*/
    
    var encours: [Chequier] = []
    // url des chéquiers archivés
    var archivés: [String] = []
    
    public init() {}
}

struct ChequeView : View {
    @Binding var cheque: Cheque
    
    init(_ cheque: Binding<Cheque>) {
        _cheque = cheque
    }
    
    var body: some View {
        GroupBox("chèque") {
            VStack {
                HStack {
                    TextField("numéro", value:$cheque.numéro, format:.number)
                        .frame(width:150)
                }
                HStack(spacing:50) {
                    JMAPicker($cheque.emission, "émis le", {})
                    JMAPicker(Binding<JMA>(
                        get:{cheque.remise ?? cheque.emission},
                        set:{cheque.remise = $0}
                    ), "date remise", {})
                  /*  if let remise = cheque.remise {
                        JMAPicker(Binding<JMA>(
                            get:{cheque.débit ?? remise},
                            set:{cheque.débit = $0}
                        ), "date débit", {})
                    }*/
                }
            }
        }
    }
}

struct ChequePicker: View {
    @Binding var cheque: Int?
    var body: some View {
        TextField("numéro du cheque", value:$cheque, format:.number)
            .frame(width:120)
    }
}
