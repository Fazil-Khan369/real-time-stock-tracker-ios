//
//  FeaturedSymbolCard.swift
//  RealTimeStockTracker
//
//  Created by Fazil P on 06/04/2026.


import SwiftUI

struct FeaturedSymbolCard: View {
    let stock: Stock

    private var isPositive: Bool { stock.change >= 0 }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(stock.companyName.uppercased())
                        .font(.system(size: 10, weight: .bold))
                        .foregroundStyle(MarketTheme.primary)
                        .tracking(-0.2)

                    Text(stock.symbol)
                        .font(.system(size: 24, weight: .black))
                        .foregroundStyle(MarketTheme.onSurface)
                        .tracking(-0.5)
                }

                Spacer(minLength: 0)

                ZStack {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(MarketTheme.surfaceContainerHigh.opacity(0.5))
                        .frame(width: 40, height: 40)
                        .overlay {
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .stroke(MarketTheme.outline.opacity(0.4), lineWidth: 0.5)
                        }

                    Image(systemName: stock.featuredIconSystemName)
                        .font(.system(size: 18, weight: .medium))
                        .foregroundStyle(MarketTheme.onSurfaceVariant)
                }
            }
            .padding(.bottom, 20)

            HStack(alignment: .bottom) {
                Text(String(format: "$%.2f", stock.price))
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(MarketTheme.onSurface)

                Spacer(minLength: 0)

                HStack(spacing: 4) {
                    Image(systemName: isPositive ? "arrow.up" : "arrow.down")
                        .font(.system(size: 10, weight: .bold))
                    Text(String(format: "%+.2f%%", stock.change))
                        .font(.system(size: 12, weight: .bold))
                }
                .foregroundStyle(isPositive ? MarketTheme.secondary : MarketTheme.tertiary)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background {
                    Capsule()
                        .fill((isPositive ? MarketTheme.secondary : MarketTheme.tertiary).opacity(0.12))
                        .overlay {
                            Capsule()
                                .stroke((isPositive ? MarketTheme.secondary : MarketTheme.tertiary).opacity(0.22), lineWidth: 0.5)
                        }
                }
            }
        }
        .padding(20)
        .glassCard(cornerRadius: 16)
    }
}

#Preview {
    FeaturedSymbolCard(stock: Stock(symbol: "AAPL", price: 189.42, change: 1.24))
        .padding()
        .background(MarketTheme.surface)
}
