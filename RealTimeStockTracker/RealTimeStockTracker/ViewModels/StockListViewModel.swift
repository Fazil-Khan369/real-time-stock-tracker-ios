//
//  StockListViewModel.swift
//  RealTimeStockTracker
//
//  Created by Fazil P on 03/04/2026.
//

import Foundation

internal import Combine

@MainActor
final class StockListViewModel: ObservableObject {

    static let symbols = [
        "AAPL", "GOOG", "TSLA", "AMZN", "MSFT",
        "NVDA", "META", "NFLX", "BABA", "ORCL",
        "INTC", "AMD",  "IBM",  "UBER", "LYFT",
        "SHOP", "SQ",   "TWTR", "SNAP", "ZOOM",
        "PYPL", "ADBE", "CRM",  "SAP",  "SONY"
    ]

    @Published var stocks: [Stock] = []
    @Published var isConnected = false

    private let webSocketManager = WebSocketManager()
    private var timer: Timer?

    enum SortOption {
        case price
        case change
    }

    // MARK: - Lifecycle

    init() {
        stocks = Self.symbols.map { symbol in
            Stock(symbol: symbol, price: 0.0, change: 0.0)
        }
    }

    func startFeed() {
        webSocketManager.onMessageReceived = { [weak self] text in
            Task { @MainActor [weak self] in
                self?.parseMessage(text)
            }
        }
        webSocketManager.connect()
        isConnected = true
        startTimer()
    }

    func stopFeed() {
        timer?.invalidate()
        timer = nil
        webSocketManager.disconnect()
        isConnected = false
    }

    func sort(by option: SortOption) {
        switch option {
        case .price:
            stocks.sort { $0.price > $1.price }
        case .change:
            stocks.sort { $0.change > $1.change }
        }
    }

    // MARK: - Timer

    private func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            Task { @MainActor [weak self] in
                self?.sendRandomUpdates()
            }
        }
    }

    // MARK: - Send

    private func sendRandomUpdates() {
        let symbol = Self.symbols.randomElement()!
        let price = generateRandomPrice()
        let message = "\(symbol):\(price)"
        webSocketManager.send(message: message)
    }

    private func generateRandomPrice() -> Double {
        Double.random(in: 100...500)
    }

    // MARK: - Receive & Parse

    private func parseMessage(_ text: String) {
        let parts = text.split(separator: ":")
        guard parts.count == 2,
              let price = Double(parts[1]) else { return }

        let symbol = String(parts[0])
        updateStock(symbol: symbol, price: price)
    }

    // MARK: - Update

    private func updateStock(symbol: String, price: Double) {
        guard let index = stocks.firstIndex(where: { $0.symbol == symbol }) else { return }

        let oldPrice = stocks[index].price
        stocks[index].price = price
        stocks[index].change = oldPrice > 0 ? price - oldPrice : 0
    }
}
