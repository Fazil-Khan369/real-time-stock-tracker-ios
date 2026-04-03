//
//  StockRowView.swift
//  RealTimeStockTracker
//
//  Created by Fazil P on 03/04/2026.
//

import SwiftUI

struct StockRowView: View {
    let stock: Stock

    var body: some View {
        HStack {
            Text(stock.symbol)
                .font(.headline)
                .fontWeight(.semibold)

            Spacer()

            VStack(alignment: .trailing, spacing: 4) {
                Text(String(format: "$%.2f", stock.price))
                    .font(.subheadline)
                    .fontWeight(.medium)

                HStack(spacing: 2) {
                    Image(systemName: stock.change >= 0 ? "arrow.up.right" : "arrow.down.right")
                        .font(.caption2)

                    Text(String(format: "%.2f%%", stock.change))
                        .font(.caption)
                        .fontWeight(.medium)
                }
                .foregroundColor(stock.change >= 0 ? .green : .red)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    StockRowView(stock: Stock(symbol: "AAPL", price: 189.45, change: 1.23))
        .padding()
}