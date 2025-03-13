//
//  EnterUserView.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-03-12.
//
// disabled() below
// hackingwithswift.com/quick-start/swiftui/enabling-and-disabling-elements-in-forms
// sheet below
// hackingwithswift.com/quick-start/swiftui/how-to-present-a-new-view-using-sheets
import SwiftUI

struct EnterUserView: View {
    
    @State private var textInput = ""
    @State private var usernameExist = false
    @State private var showingTermsAndConditions = false
    @Environment(\.modelContext) private var modelContext
    
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()
            Circle().fill(.gray.opacity(0.1)).frame(width: 600, height:900)
            VStack{
                Text("Create account")
                    .font(.title)
                    .bold()
                    .padding(.bottom, 20)
                
                TextField("Enter your username", text: $textInput)
                    .padding()
                    .frame(width: 300, height:50)
                    .background(.gray.opacity(0.5))
                    .cornerRadius(10.0)
                
                Button("Confirm"){
                    
                    let newUser = User(name: textInput)
                    modelContext.insert(newUser)
                    textInput = ""
                    usernameExist = true
                    print("New user created: \(newUser.name), Watchlist ID: \(newUser.watchlist?.id ?? UUID())")
                    
                }
                .padding()
                .frame(width: 300, height:50)
                .background(textInput.isEmpty ? .gray.opacity(0.16) : .gray.opacity(0.5))
                .cornerRadius(10.0)
                .buttonStyle(PlainButtonStyle())
                .disabled(textInput.isEmpty)
                
                Button("Terms and conditions"){
                    showingTermsAndConditions.toggle()
                }
                .sheet(isPresented: $showingTermsAndConditions){
                    TermsAndConditionsView()
                }
                .padding()
                
                
            }
        }
    }
}

#Preview {
    EnterUserView()
}
