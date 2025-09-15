//
//  WiseInvestApp.swift
//  WiseInvest
//
//  Created by 宋寒旭 on 2025/9/15.
//

import SwiftUI

@main
struct WiseInvestApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
