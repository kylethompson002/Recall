//
//  FirebaseUIAuthView.swift
//  Recall
//
//  Created by Kyle Thompson on 12/23/25.
//

import SwiftUI
import FirebaseAuthSwiftUI

struct AuthView: View {
    
    @Environment(AppController.self) private var appController
    
    @State private var isSignUp: Bool = false
    
    
    var body: some View {
        VStack {
            Spacer()
            
            TextField("Email", text: Bindable(appController).email)
                .textFieldStyle(.roundedBorder)
            SecureField("Password", text: Bindable(appController).password)
                .textFieldStyle(.roundedBorder)
            
            Button {
                authenticate()
            } label: {
                HStack {
                    Spacer()
                    Text(isSignUp ? "Sign Up" : "Sign In")
                    Spacer()
                }
            }.buttonStyle(.borderedProminent)
            
            Button(isSignUp ? "I already have an account" : "I don't have an account", action: { isSignUp.toggle() })
        
        }
        .padding()
    }
    
    func authenticate() {
        if isSignUp {
            signUp()
        } else {
            
        }
    }
    
    func signUp() {
        Task {
            do {
                try await appController.signUp()
            } catch {
                print(error.localizedDescription)
                
            }
        }
    }
    func signIn() {
        Task {
            do {
                try await appController.signIn()
                
            } catch {
                print(error.localizedDescription)
                
            }
        }
    }
}

#Preview {
    AuthView()
}
