//
//  Item.swift
//  Countdown mobile app
//
//  Created by Hershey on 12/15/25.
//

import Foundation

struct Item: Identifiable{
    var id = UUID()
    var event: String
    var date: Date
    var timeLeft: Int
    
}
