//
//  StockRowView.swift
//  RealTimeStockTracker
//
//  Created by Fazil P on 03/04/2026.

import SwiftUI

struct StockRowView: View {
    let stock: Stock

    private var isPositive: Bool { stock.change >= 0 }

    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(MarketTheme.surfaceContainerHigh)
                    .frame(width: 48, height: 48)
                    .overlay {
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .stroke(MarketTheme.outline.opacity(0.45), lineWidth: 0.5)
                    }

                Text(stock.symbol)
                    .font(.system(size: 11, weight: .black))
                    .foregroundStyle(MarketTheme.primary)
                    .minimumScaleFactor(0.7)
                    .lineLimit(1)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(stock.companyName)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(MarketTheme.onSurface)
                    .lineLimit(1)

                Text(stock.exchange)
                    .font(.system(size: 10, weight: .medium))
                    .foregroundStyle(MarketTheme.onSurfaceVariant)
                    .tracking(1.2)
            }

            Spacer(minLength: 0)

            VStack(alignment: .trailing, spacing: 4) {
                Text(String(format: "$%.2f", stock.price))
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(MarketTheme.onSurface)

                Text(String(format: "%+.2f%%", stock.change))
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(isPositive ? MarketTheme.secondary : MarketTheme.tertiary)
            }
        }
        .padding(16)
        .glassCard(cornerRadius: 16)
    }
}

#Preview {
    StockRowView(stock: Stock(symbol: "MSFT", price: 374.07, change: 0.42))
        .padding()
        .background(MarketTheme.surface)
}
