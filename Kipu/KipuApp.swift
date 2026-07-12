//
//  KipuApp.swift
//  Kipu
//
//  Created by Alberto De La Torre on 11/7/26.
//

import SwiftUI
import SwiftData

@main
struct KipuApp: App {
    let container: ModelContainer
    
    init() {
        do {
            container = try ModelContainer(for: Account.self, Movement.self)
            Seeder.seedIfNeeded(context: container.mainContext)
        } catch {
            fatalError("Could not create ModelCOntainer: \(error)")
        }
    }
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(container)
    }
}
