//
//  Item.swift
//  PWAI lab 1
//
//  Created by Filip Hodun on 04/03/2026.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
