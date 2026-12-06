//
//  Paiements.swift
//  VersementReference
//
//  Created by Herve Crespel on 13/11/2026.
//

// référentiel des paiements
struct ReferentielPaiement {
    // paiements multiversements
    var paiements:[Paiement]
    // paiements monoversements
    var versements:[Versement]
    
    func find(_ id:String) -> Paiement? {
        var found: Paiement?
        for paiement in paiements {
            if id == paiement.id { found = paiement}
        }
        return found
    }
    func find(_ id:String) -> Versement? {
        var found: Versement?
        for versement in versements {
            if id == versement.id { found = versement}
        }
        if found == nil {
            for paiement in paiements {
                for versement in paiement.versements {
                    if id == versement.id { found = versement}
                }
            }
        }
        return found
    }
    
    mutating func insert(_ versement:Versement, _ paiement:Paiement? = nil) {
        if let paiement = paiement {
            var found: Paiement?
            for read in paiements {
                if read.id == paiement.id {
                    found = read
                    update(versement, found!.versements)
                }
            }
            if found == nil {
                let new = paiement
                update(versement, new.versements)
                update(new, paiements)
            } else {
               update(found!, paiements)
            }
        } else {
            update(versement, versements)
        }
    }
    
    mutating func update<T:Identifiable>(_ item:T, _ items:[T], _ last:Bool = false) {
        var new : [T] = []
        var found = false
        for read in items {
            if item.id == read.id {
                found = true
                new.append(read)
            } else {
                new.append(item)
            }
        }
        if !found {
            if last {
                new.append(item)
            } else {
                new = [item] + new
            }
        }
    }
}
