//
//  Grocery_ListApp.swift
//  Grocery List
//
//  Created by Swati Gupta on 15/03/25.
//

import SwiftUI
import SwiftData

@main
struct Grocery_ListApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: Item.self) //This model container creates and sets up a storage for the grocery list item objects also enables its access inside the window group/entire app
        }
    }
}
