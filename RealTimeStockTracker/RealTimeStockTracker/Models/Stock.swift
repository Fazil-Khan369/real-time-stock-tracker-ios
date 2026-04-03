//
//  Stock.swift
//  RealTimeStockTracker
//
//  Created by Fazil P on 03/04/2026.
//

import Foundation

struct Stock: Identifiable {
    let id = UUID()
    let symbol: String
    var price: Double
    var change: Double
}