//
//  HomePage.swift
//  Recall
//
//  Created by Kyle Thompson on 12/21/25.
//

import SwiftUI
import FirebaseAuth

struct HomePage: View {
    
    @Environment(AppController.self) private var appController
    
    
    @State private var showingError = false
    @State private var errorMessage = ""
    
    var body: some View {
        VStack {
            Text("Home")
            Button("Sign out", action: {
                do {
                    try appController.signOut()
                } catch {
                    print(error.localizedDescription)
                }
                    
                })
        }
    }

}

#Preview {
    HomePage()

}
