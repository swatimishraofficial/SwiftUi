//
//  WishListAppApp.swift
//  WishListApp
//
//  Created by Swati Gupta on 14/03/25.
//

import SwiftUI
import SwiftData

@main
struct WishListAppApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: Wish.self)
        }
    }
}
