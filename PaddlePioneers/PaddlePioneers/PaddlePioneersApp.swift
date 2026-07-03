//
//  PaddlePioneersApp.swift
//  PaddlePioneers
//
//  Created by Work on 14/05/2024.
//

import SwiftUI

@main
struct PaddlePioneersApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
