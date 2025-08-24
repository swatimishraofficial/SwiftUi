//
//  Movie.swift
//  WatchList
//
//  Created by Swati Gupta on 25/03/25.
//

import Foundation
import SwiftData

@Model
class Movie {
    var title: String
    var genre: Genre
    
    init(title: String, genre: Genre) {
        self.title = title
        self.genre = genre
    }
}

extension Movie {
    @MainActor
    static var preview: ModelContainer {
        let container = try! ModelContainer(for: Movie.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
        
        container.mainContext.insert(Movie(title: "John Wick", genre: Genre(rawValue: 3)!))
        container.mainContext.insert(Movie(title: "Interstellar", genre: Genre(rawValue: 9)!))
        container.mainContext.insert(Movie(title: "Toy Story", genre: Genre(rawValue: 11)!))
        container.mainContext.insert(Movie(title: "Blade runner", genre: Genre(rawValue: 2)!))
        container.mainContext.insert(Movie(title: "Up", genre: Genre(rawValue: 7)!))
        container.mainContext.insert(Movie(title: "The conjuring", genre: Genre(rawValue: 13)!))
        container.mainContext.insert(Movie(title: "The Revenant", genre: Genre(rawValue: 5)!))
        container.mainContext.insert(Movie(title: "Dirty Dancing", genre: Genre(rawValue: 10)!))
        
        return container
    }
}
