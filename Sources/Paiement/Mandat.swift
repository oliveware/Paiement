//
//  Mandat.swift
//  Semantex
//
//  Created by Herve Crespel on 27/01/2025.
//
import SwiftUI
import Putex

public struct Mandat: Codable {
    var num: String = ""
    var tiers:String = ""
    var ICS: String = ""
    var motif:String = ""
    
    public init(_ num:String, _ motif:String, _ ICS:String, _ tiers:String) {
        self.num = num
        self.motif = motif
        self.ICS = ICS
        self.tiers = tiers
    }
    
    init() {}
    
}


struct MandatView: View {
    @Binding var mandat:Mandat

    var done : () -> Void
    
    init(_ moyen:Binding<Mandat>, _ done:@escaping () -> Void) {
        _mandat = moyen
        self.done = done
    }
    var body: some View {
        GroupBox("mandat") {
            HStack {
                TextField("numéro",text:$mandat.num)
                    .frame(width:170)
                TextField("motif",text:$mandat.motif)
                    .frame(width:180)
                TextField("ICS",text:$mandat.ICS)
                    .frame(width:180)
            }.padding(.leading,10)
        }
    }
}
