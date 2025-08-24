//
//  WatchListApp.swift
//  WatchList
//
//  Created by Swati Gupta on 25/03/25.
//

import SwiftUI
import SwiftData

@main
struct WatchListApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: Movie.self)
        }
    }
}
