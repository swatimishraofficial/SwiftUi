//
//  Tip.swift
//  Grocery List
//
//  Created by Swati Gupta on 19/03/25.
//

import Foundation
import TipKit

struct ButtonTip: Tip {
    var title: Text = Text("Essential Foods")
    var message: Text? = Text("Add some everyday essentials to your list.")
    var image: Image? = Image(systemName: "info.circle")
}
