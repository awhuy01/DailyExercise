//
//  DailyExerciseApp.swift
//  DailyExercise
//
//  Created by 이유화 on 11/18/25.
//

import SwiftUI

@main
struct DailyExerciseApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
