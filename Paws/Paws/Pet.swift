//
//  Pet.swift
//  Paws
//
//  Created by Swati Gupta on 19/03/25.
//

import Foundation
import SwiftData

@Model
final class Pet {
    var name: String
    @Attribute(.externalStorage) var photo: Data? //
    
    init(name: String, photo: Data? = nil) {
        self.name = name
        self.photo = photo
    }
}

extension Pet {
    @MainActor
    static var preview: ModelContainer {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try! ModelContainer(for: Pet.self, configurations: config)
        
        container.mainContext.insert(Pet(name: "Blush"))
        container.mainContext.insert(Pet(name: "Oscar"))
        container.mainContext.insert(Pet(name: "Laila"))
        container.mainContext.insert(Pet(name: "Rex"))
        container.mainContext.insert(Pet(name: "Bailey"))
        container.mainContext.insert(Pet(name: "Whiskey"))
        container.mainContext.insert(Pet(name: "Sugar"))
        container.mainContext.insert(Pet(name: "Daisy"))
        
        return container
    }
}
