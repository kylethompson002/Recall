//
//  AppController.swift
//  Recall
//
//  Created by Kyle Thompson on 12/27/25.
//

import SwiftUI
import FirebaseAuth

enum AuthState {
    case undefined, authtnicated, notAuthtnicated
}

@Observable
class AppController {
    
    var authState: AuthState = .undefined
    var email = ""
    var password = ""
    
    func listenToAuthChanges() {
        Auth.auth().addStateDidChangeListener { (auth, user) in
            self.authState = user != nil ? .authtnicated : .notAuthtnicated
        }
        
    }
    
    func signUp() async throws {
       _ = try await Auth.auth().createUser(withEmail: email, password: password)
    }
    func signIn() async throws {
        _ = try await Auth.auth().signIn(withEmail: email, password: password)

    }
    
    func signOut() throws {
        try Auth.auth().signOut()
    }
    
    
    
}
