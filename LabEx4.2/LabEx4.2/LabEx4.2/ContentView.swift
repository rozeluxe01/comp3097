//
//  ContentView.swift
//  LabEx4.2
//
//  Created by Tech on 2026-02-03.
//

import SwiftUI

struct SecondView: View{
    
    let text:String
    
    @Environment(\.dismiss) private var dismiss
    var body: some View{
        VStack{
            Button("Back"){
                dismiss()
            }
        }
        .navigationTitle("Second View")
    }
}

struct ModalView: View{
    @Environment(\.dismiss) private var dismiss
    
    //let onDismiss:(String)->Void
    let onOK:(String)->Void
    let onCancel:(String)->Void
    
    var body: some View{
        VStack{
            Button("OK"){
                onOK("message on OK")
                dismiss()
            }
            
            Button("Cancel"){
                onCancel("message on Cancel")
                dismiss()
            }
        }
    }
}

struct ContentView: View {
    
    @State private var showModal = false
    
    
    var body: some View {
        NavigationStack{
            
            VStack {
                
                NavigationLink("Open Second"){
                    SecondView(text: "message")
                }
                
                Button("Open Modal"){
                    showModal = true
                }
                .sheet(isPresented: $showModal){
                    ModalView(
                        onOK: {t in print(t)},
                        onCancel: {t in print(t)} )
                }
                .navigationTitle("Home")
                
            }
            .padding()
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
