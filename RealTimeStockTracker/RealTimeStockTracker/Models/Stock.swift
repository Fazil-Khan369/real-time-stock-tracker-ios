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
    /// Percent change since the previous tick (demo feed).
    var change: Double

    var companyName: String {
        Self.companyNames[symbol] ?? symbol
    }

    var exchange: String { "NASDAQ" }

    var featuredIconSystemName: String {
        switch symbol {
        case "AAPL": return "chart.line.uptrend.xyaxis"
        case "TSLA": return "bolt.fill"
        case "NVDA": return "cpu"
        default: return "chart.xyaxis.line"
        }
    }

    private static let companyNames: [String: String] = [
        "AAPL": "Apple Inc.",
        "GOOG": "Alphabet Inc.",
        "TSLA": "Tesla, Inc.",
        "AMZN": "Amazon.com Inc.",
        "MSFT": "Microsoft Corporation",
        "NVDA": "NVIDIA Corp",
        "META": "Meta Platforms Inc.",
        "NFLX": "Netflix, Inc.",
        "BABA": "Alibaba Group",
        "ORCL": "Oracle Corporation",
        "INTC": "Intel Corporation",
        "AMD": "Advanced Micro Devices",
        "IBM": "IBM Corporation",
        "UBER": "Uber Technologies",
        "LYFT": "Lyft, Inc.",
        "SHOP": "Shopify Inc.",
        "SQ": "Block, Inc.",
        "TWTR": "Twitter, Inc.",
        "SNAP": "Snap Inc.",
        "ZOOM": "Zoom Video Communications",
        "PYPL": "PayPal Holdings",
        "ADBE": "Adobe Inc.",
        "CRM": "Salesforce, Inc.",
        "SAP": "SAP SE",
        "SONY": "Sony Group Corporation"
    ]
}