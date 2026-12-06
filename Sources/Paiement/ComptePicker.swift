//
//  ContactPicker.swift
//  VersementReference
//
//  Created by Herve Crespel on 16/10/2026.
//

//
//  ContactPicker.swift
//  Attribex
//
//  Created by Herve Crespel on 14/06/2025.
//

import SwiftUI
//import Putex
//import Taxionomy
/*
struct ComptePicker : View {
    @Binding var trace:OperationBancaire.Trace
   // @Binding var iban: String
    var prompt:Mot
    var comptes:(labels:[String], iban:[String])
    @State var edition : Bool
    @State var choix : String?
    
    var nomcompte:String {
        var nom = trace.iban
        for c in 0..<comptes.iban.count {
            if comptes.iban[c] == trace.iban {
                nom = comptes.labels[c] ; break
            }
        }
        return nom
    }
    
    init(_ trace:Binding<OperationBancaire.Trace>, _ prompt:Mot, _ comptes:(labels:[String], iban:[String]) ) {
        _trace = trace
        self.prompt = prompt
        self.comptes = comptes
        edition = trace.wrappedValue.isNaN
    }
    init(_ trace:Binding<OperationBancaire.Trace>,_ prompt:String, _ comptes:(labels:[String], iban:[String])) {
        _trace = trace
        let mot = Mot(prompt, prompt + "s")
        self.prompt = mot
        self.comptes = comptes
        edition = trace.wrappedValue.isNaN
    }
    
    var body: some View {
        if edition {
            if let choix = choix {
                if choix == "tiers" {
                 /*   HeadMultipicker($trace.tiers, [
                        (prompt:"particulier", cas:.human),
                        (prompt:"entreprise", cas:.company)
                    ] , prompt)*/
                } else {
                    Picker(selection: $trace.iban, label: Text("compte")) {
                        ForEach (0 ..< comptes.iban.count, id:\.self) { i in
                            Text(comptes.labels[i]).tag(i)
                        }
                    }.frame(width: 150, height: 25, alignment: .leading)
                }
            } else {
                HStack {
                    Button("compte", action: { choix = "compte"})
                    Button("tiers", action: { choix = "tiers"})
                }
            }
        } else {
            if let head = trace.tiers {
                Text(head.label + " "  + trace.iban)
            } else {
                Text(nomcompte)
            }
        }

    }
    
   
}

struct ComptePickerPreview : View {
    @State var trace = OperationBancaire.Trace(tiers:"", iban:"")
    var mot = Mot("client","clients")
    var comptes = (labels:["courant","livret"], iban:["1254896","8795396"])
    
    var body: some View {
        VStack {
            ComptePicker($trace, mot, comptes)
            Text(trace.tiers)
                .padding(20)
        }
    }
}

#Preview {
    ComptePickerPreview()
        .padding(20)
        .frame(maxWidth:.infinity, maxHeight:.infinity, alignment:.top)
        
}
*/
