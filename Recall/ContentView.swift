//
//  ContentView.swift
//  Recall
//
//  Created by Kyle Thompson on 12/21/25.
//

import SwiftUI

struct ContentView: View {
    
    @Environment(AppController.self) private var appController

    var body: some View {
        Group {
            switch appController.authState {
            case .undefined: ProgressView()
            case.notAuthtnicated: AuthView()
                case .authtnicated: HomePage()
            }
        }
    }
}

#Preview {
    ContentView()
}
