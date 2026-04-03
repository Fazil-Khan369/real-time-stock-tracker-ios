//
//  StockDetailView.swift
//  RealTimeStockTracker
//
//  Created by Fazil P on 03/04/2026.
//

import SwiftUI

struct StockDetailView: View {
    @ObservedObject var viewModel: StockListViewModel
    let stock: Stock

    var currentStock: Stock {
        viewModel.stocks.first(where: { $0.id == stock.id }) ?? stock
    }

    var body: some View {
        VStack(spacing: 24) {
            Text(currentStock.symbol)
                .font(.largeTitle)
                .fontWeight(.bold)

            VStack(spacing: 12) {
                Text(String(format: "$%.2f", currentStock.price))
                    .font(.system(size: 48, weight: .bold, design: .rounded))

                HStack(spacing: 4) {
                    Image(systemName: currentStock.change >= 0 ? "arrow.up.right" : "arrow.down.right")
                    Text(String(format: "%.2f%%", currentStock.change))
                        .fontWeight(.semibold)
                }
                .font(.title3)
                .foregroundColor(currentStock.change >= 0 ? .green : .red)
            }

            GroupBox {
                VStack(alignment: .leading, spacing: 8) {
                    Text("About")
                        .font(.headline)

                    Text("Real-time market data for \(currentStock.symbol). Price and change values update live via WebSocket connection.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }

            Spacer()
        }
        .padding()
        .navigationTitle(currentStock.symbol)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        StockDetailView(viewModel: StockListViewModel(), stock: Stock(symbol: "AAPL", price: 189.45, change: 1.23))
    }
}
