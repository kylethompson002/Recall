//
//  Created by Kyle Thompson on 12/21/25.
//

import SwiftUI
import FirebaseAuth
import FirebaseCore

class AppDelegate: NSObject, UIApplicationDelegate {
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil
    ) -> Bool {
        // Setup work here
        // Use Firebase library to configure APIs
        FirebaseApp.configure()
        
        
        return true
    }
}
