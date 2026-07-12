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
    @State private var unlocked = false

    init() {
        do {
            container = try ModelContainer(for: Account.self, Movement.self)
            Seeder.seedIfNeeded(context: container.mainContext)
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }

    var body: some Scene {
        WindowGroup {
            if unlocked {
                ContentView()
                    .transition(.opacity)
            } else {
                LockView {
                    withAnimation(.easeOut(duration: 0.3)) {
                        unlocked = true
                    }
                }
            }
        }
        .modelContainer(container)
    }
}
