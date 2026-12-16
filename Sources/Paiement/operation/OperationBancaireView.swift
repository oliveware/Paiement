//
//  OperationBancaireView.swift
// Paiement
//
//  Created by Herve Crespel on 17/10/2026.
//
import SwiftUI
import Putex

struct OperationBancaireView: View {
    @Binding var operation:OperationBancaire
    @State private var date: JMA
    @State private var montant: Montant
   
    @State var typetrace : Typetrace
    @State var edition:Bool
    
    init(_ operation:Binding<OperationBancaire>, _ type:Typetrace)
    {
        _operation = operation
        typetrace = type
        date = JMA(operation.wrappedValue.date)
        montant = Montant(operation.wrappedValue.montant)
        edition = operation.wrappedValue.isNaN
    }
    
    
    
    var titre: some View {
        HStack {
            //Button(action:{typetrace.next()}){Image(systemName: "arrow.left.arrow.right")}

            Spacer()
            Text(typetrace.titre).font(.title)
                .foregroundColor(typetrace.debit == false ? .green : .pink)
                .padding()
            Spacer()
        }
    }
    
    var forward: some View {
        Image(systemName: "arrow.forward")
            .resizable()
            .aspectRatio(contentMode: .fill)
            .frame(width: 23,height:23)
            .padding(.horizontal,20)
        
    }
    var backward: some View {
        Image(systemName: "arrow.backward")
            .resizable()
            .aspectRatio(contentMode: .fill)
            .frame(width: 23,height:23)
            .padding(.horizontal,20)
        
    }
    
    var body:some View {
        
        VStack {
            titre
            HStack {
                JMAPicker($date, "date", {})
                    .onChange(of: date, {operation.date = date.astring})
                TextField("motif", text:$operation.motif)
            }
            HStack {
                if typetrace.debit {
                    MonCompteView
                    forward.foregroundColor(.pink)
                    MontantView($montant)
                        .onChange(of: montant.cents, {operation.montant = montant.cents})
                    forward.foregroundColor(.green)
                    switch typetrace.lookup {
                    case .mescomptes:       MonCompteView
                    case .caisse:           CaisseView
                    case .tierseul:         TiersView
                    case .tiersetcomptes:   ComptiersView
                    }
                } else {
                    MonCompteView
                    backward.foregroundColor(.green)
                    MontantView($montant)
                        .onChange(of: montant.cents, {operation.montant = montant.cents})
                    backward.foregroundColor(.red)
                    switch typetrace.lookup {
                    case .mescomptes:       MonCompteView
                    case .caisse:           CaisseView
                    case .tierseul:         TiersView
                    case .tiersetcomptes:   ComptiersView
                    }
                }
            }
            if !operation.isNaN {
                HStack{
                    ReleveView(Binding<OperationBancaire.Releve>(
                        get: {operation.relevé ?? OperationBancaire.Releve()},
                        set: {operation.relevé = $0}
                    ))
                    Spacer()
                }
            }
        }
    }
    
    
    var MonCompteView: some View {
        HStack{
            if edition {
                TextField("compte", text:$operation.moncompte)
                if operation.checked {
                    Button(action:{edition = false})
                    {Image(systemName: "checkmark")}
                        .buttonStyle(.plain)
                }
            } else {
                Text(operation.moncompte)
                Button(action:{edition = true})
                {Image(systemName: "pencil")}
                    .buttonStyle(.plain)
            }
        }
    }
    
    
    
    
    var CaisseView: some View {
        HStack{
            if edition {
                TextField("caisse", text:$operation.moncompte)
                if operation.checked {
                    Button(action:{edition = false})
                    {Image(systemName: "checkmark")}
                        .buttonStyle(.plain)
                }
            } else {
                Text(operation.moncompte)
                Button(action:{edition = true})
                {Image(systemName: "pencil")}
                    .buttonStyle(.plain)
            }
        }
    }
    
    
    var ComptiersView : some View {
        HStack{
            if edition {
                VStack {
                    TextField("tiers", text:$operation.tiers)
                    TextField("compte", text:$operation.comptiers)
                }
                if operation.checked {
                    Button(action:{edition = false})
                    {Image(systemName: "checkmark")}
                        .buttonStyle(.plain)
                }
            } else {
                GroupBox(operation.tiers) {
                    Text(operation.comptiers)
                }
                Button(action:{edition = true})
                {Image(systemName: "pencil")}
                    .buttonStyle(.plain)
            }
        }
    }
    
    
    var TiersView : some View {
        HStack{
            if edition {
                VStack {
                    TextField("tiers", text:$operation.tiers)
                }
                if operation.checked {
                    Button(action:{edition = false})
                    {Image(systemName: "checkmark")}
                        .buttonStyle(.plain)
                }
            } else {
                Text(operation.tiers)
                Button(action:{edition = true})
                {Image(systemName: "pencil")}
                    .buttonStyle(.plain)
            }
        }
    }
}

struct ReleveView: View {
    @Binding var relevé:OperationBancaire.Releve
    @State var edition :Bool
    var length = 300
    
    init(_ relevé:Binding<OperationBancaire.Releve>, _ large:Int = 300) {
        _relevé = relevé
        length = large
        edition = relevé.wrappedValue.isNaN
    }
    var body:some View {
        HStack {
            if edition {
                TextField("date", text:$relevé.date).frame(width:90)
                TextField("libellé", text:$relevé.libellé)
                    .frame(width:400)
                TextField("montant en cents", value:$relevé.montant, format:.number)
                Button(action:{edition = false})
                {Image(systemName: "checkmark")}
                    .buttonStyle(.plain)
            } else {
                Text(relevé.show(length))
                Button(action:{edition = true})
                {Image(systemName: "pencil")}
                    .buttonStyle(.plain)
            }
        }.frame(width:500, alignment: .leading)
    }
}
    
struct OperationBancairePreview: View {
    @State var operation = OperationBancaire()

    var body: some View {
        OperationBancaireView($operation, .VR)
            .padding()
            .frame(width:700, height:150)
    }
}

#Preview  {
    OperationBancairePreview()
}
