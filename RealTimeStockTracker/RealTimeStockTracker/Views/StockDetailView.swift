//
//  StockDetailView.swift
//  RealTimeStockTracker
//
//  Created by Fazil P on 03/04/2026.


import SwiftUI

struct StockDetailView: View {
    @ObservedObject var viewModel: StockListViewModel
    let stock: Stock

    private var current: Stock {
        viewModel.stocks.first(where: { $0.id == stock.id }) ?? stock
    }

    private var isPositive: Bool { current.change >= 0 }
    private var isConnected: Bool { viewModel.isConnected }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                HStack {
                    HStack(spacing: 6) {
                        Circle()
                            .fill(isConnected ? MarketTheme.secondary : MarketTheme.tertiary)
                            .frame(width: 7, height: 7)
                        Text(isConnected ? "CONNECTED" : "DISCONNECTED")
                            .font(.system(size: 10, weight: .bold))
                            .tracking(1.1)
                            .foregroundStyle(isConnected ? MarketTheme.secondary : MarketTheme.onSurfaceVariant)
                    }
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background {
                        Capsule()
                            .fill((isConnected ? MarketTheme.secondaryContainer : MarketTheme.surfaceContainerHigh).opacity(0.45))
                            .overlay {
                                Capsule()
                                    .stroke((isConnected ? MarketTheme.secondary : MarketTheme.outline).opacity(0.35), lineWidth: 0.5)
                            }
                    }

                    Spacer()
                }
                .padding(.top, 8)

                VStack(alignment: .leading, spacing: 8) {
                    Text(current.companyName.uppercased())
                        .font(.system(size: 10, weight: .bold))
                        .foregroundStyle(MarketTheme.primary)
                        .tracking(1.5)

                    Text(current.symbol)
                        .font(.system(size: 40, weight: .black))
                        .foregroundStyle(MarketTheme.onSurface)
                        .tracking(-1)

                    Text(current.exchange)
                        .font(.system(size: 11, weight: .medium))
                        .foregroundStyle(MarketTheme.onSurfaceVariant)
                        .tracking(1.5)
                }
                VStack(alignment: .leading, spacing: 12) {
                    Text(String(format: "$%.2f", current.price))
                        .font(.system(size: 44, weight: .bold))
                        .foregroundStyle(MarketTheme.onSurface)

                    HStack(spacing: 6) {
                        Image(systemName: isPositive ? "arrow.up" : "arrow.down")
                            .font(.system(size: 14, weight: .bold))
                        Text(String(format: "%+.2f%%", current.change))
                            .font(.system(size: 17, weight: .bold))
                    }
                    .foregroundStyle(isPositive ? MarketTheme.secondary : MarketTheme.tertiary)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 10)
                    .background {
                        Capsule()
                            .fill((isPositive ? MarketTheme.secondary : MarketTheme.tertiary).opacity(0.12))
                            .overlay {
                                Capsule()
                                    .stroke((isPositive ? MarketTheme.secondary : MarketTheme.tertiary).opacity(0.22), lineWidth: 0.5)
                            }
                    }
                }

                VStack(alignment: .leading, spacing: 10) {
                    Text("About")
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(MarketTheme.onSurface)

                    Text("Real-time market data for \(current.symbol). Price and change update live when the feed is running.")
                        .font(.system(size: 14, weight: .regular))
                        .foregroundStyle(MarketTheme.onSurfaceVariant)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(18)
                .frame(maxWidth: .infinity, alignment: .leading)
                .glassCard(cornerRadius: 16)

                Spacer(minLength: 24)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 32)
        }
        .background(MarketTheme.surface.ignoresSafeArea())
        .navigationTitle(current.symbol)
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(MarketTheme.surfaceContainer.opacity(0.9), for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
    }
}

#Preview {
    NavigationStack {
        StockDetailView(viewModel: StockListViewModel(), stock: Stock(symbol: "AAPL", price: 189.45, change: 1.23))
    }
}
