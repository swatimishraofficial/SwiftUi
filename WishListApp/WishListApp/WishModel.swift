//
//  WishModel.swift
//  WishListApp
//
//  Created by Swati Gupta on 14/03/25.
//

import Foundation
import SwiftData

@Model
class Wish {
    var title: String
    
    init(title: String) {
        self.title = title
    }
}
