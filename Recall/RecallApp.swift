//
//  RecallApp.swift
//  Recall
//
//  Created by Kyle Thompson on 12/21/25.
//

import SwiftUI
import FirebaseCore
import FirebaseAuth

@main
struct RecallApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    @State private var appController = AppController()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
            .environment(appController)
            .onAppear {
                appController.listenToAuthChanges()
            }
        }
    }
}

