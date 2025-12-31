//
//  FirebaseUIAuthView.swift
//  Recall
//
//  Created by Kyle Thompson on 12/23/25.
//


import FirebaseAuthSwiftUI
import SwiftUI

struct AuthView: View {
    
    let authService: AuthService

    @Environment(AppController.self) private var appController
    
    @State private var isSignUp: Bool = false
    
    init() {
      let configuration = AuthConfiguration()
      
      authService = AuthService(configuration: configuration)
        .withEmailSignIn()
    }
    
    var body: some View {
        AuthPickerView {
          // Your authenticated app content goes here
            authenticatedContent
        }
        .environment(authService)
        
        
//        VStack {
//            Spacer()
//            
//            TextField("Email", text: Bindable(appController).email)
//                .textFieldStyle(.roundedBorder)
//            SecureField("Password", text: Bindable(appController).password)
//                .textFieldStyle(.roundedBorder)
//            
//            Button {
//                authenticate()
//            } label: {
//                HStack {
//                    Spacer()
//                    Text(isSignUp ? "Sign Up" : "Sign In")
//                    Spacer()
//                }
//            }.buttonStyle(.borderedProminent)
//            
//            Button(isSignUp ? "I already have an account" : "I don't have an account", action: { isSignUp.toggle() })
//        
//        }
//        .padding()
    }
    
    var authenticatedContent: some View {
      NavigationStack {
        VStack(spacing: 20) {
          if authService.authenticationState == .authenticated {
            Text("Authenticated")
            
            Button("Manage Account") {
              authService.isPresented = true
            }
            .buttonStyle(.bordered)
            
            Button("Sign Out") {
              Task {
                try? await authService.signOut()
              }
            }
            .buttonStyle(.borderedProminent)
          } else {
            Text("Not Authenticated")
            
            Button("Sign In") {
              authService.isPresented = true
            }
            .buttonStyle(.borderedProminent)
          }
        }
        .navigationTitle("My App")
      }
      .onChange(of: authService.authenticationState) { _, newValue in
        // Automatically show auth UI when not authenticated
        if newValue != .authenticating {
          authService.isPresented = (newValue == .unauthenticated)
        }
      }
    }
    
//    func authenticate() {
//        if isSignUp {
//            signUp()
//        } else {
//            
//        }
//    }
//    
//    func signUp() {
//        Task {
//            do {
//                try await appController.signUp()
//            } catch {
//                print(error.localizedDescription)
//                
//            }
//        }
//    }
//    func signIn() {
//        Task {
//            do {
//                try await appController.signIn()
//                
//            } catch {
//                print(error.localizedDescription)
//                
//            }
//        }
//    }
}

//#Preview {
//    AuthView()
//}
