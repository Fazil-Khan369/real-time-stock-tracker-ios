//
//  StockListView.swift
//  RealTimeStockTracker
//
//  Created by Fazil P on 03/04/2026.


import SwiftUI

struct StockListView: View {
    @StateObject private var viewModel = StockListViewModel()
    @State private var selectedTab: MainTab = .markets
    @State private var showFilterHint = false

    private let featuredOrder = ["AAPL", "TSLA", "NVDA"]

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottom) {
                MarketTheme.surface.ignoresSafeArea()

                Group {
                    switch selectedTab {
                    case .markets:
                        marketsContent
                    case .portfolio:
                        placeholderTab(title: "Portfolio", subtitle: "Track holdings and performance.")
                    case .settings:
                        placeholderTab(title: "Settings", subtitle: "Preferences and connectivity.")
                    }
                }

                marketBottomNav
            }
            .toolbar(.hidden, for: .navigationBar)
            .navigationDestination(for: UUID.self) { id in
                Group {
                    if let stock = viewModel.stocks.first(where: { $0.id == id }) {
                        StockDetailView(viewModel: viewModel, stock: stock)
                    } else {
                        ProgressView()
                            .tint(MarketTheme.primary)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .background(MarketTheme.surface)
                    }
                }
            }
        }
        .preferredColorScheme(.dark)
        .onDisappear { viewModel.stopFeed() }
        .alert("Filter", isPresented: $showFilterHint) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Filtering will be available in a future update.")
        }
    }

    // MARK: - Markets

    private var marketsContent: some View {
        VStack(spacing: 0) {
            topBar

            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    heroSection
                    sortChips
                    featuredSection
                    constituentsSection
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 120)
            }
        }
    }

    private var topBar: some View {
        HStack {
            HStack(spacing: 12) {
                ZStack {
                    Circle()
                        .fill(MarketTheme.surfaceContainerHigh)
                        .frame(width: 32, height: 32)
                        .overlay {
                            Circle()
                                .stroke(MarketTheme.outline.opacity(0.6), lineWidth: 0.5)
                        }
                    Text("JD")
                        .font(.system(size: 10, weight: .bold))
                        .foregroundStyle(MarketTheme.onSurface)
                }

                Text("Market Architect")
                    .font(.system(size: 17, weight: .bold))
                    .foregroundStyle(Color(hex: 0xf8fafc))
                    .tracking(-0.4)
            }

            Spacer()

            HStack(spacing: 14) {
                HStack(spacing: 6) {
                    Circle()
                        .fill(viewModel.isConnected ? MarketTheme.secondary : MarketTheme.tertiary)
                        .frame(width: 6, height: 6)
                    Text(viewModel.isConnected ? "CONNECTED" : "OFFLINE")
                        .font(.system(size: 9, weight: .bold))
                        .foregroundStyle(viewModel.isConnected ? MarketTheme.secondary : MarketTheme.onSurfaceVariant)
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background {
                    Capsule()
                        .fill(MarketTheme.secondaryContainer.opacity(0.28))
                        .overlay {
                            Capsule()
                                .stroke(MarketTheme.secondary.opacity(0.2), lineWidth: 0.5)
                        }
                }

                Button {
                    // Reserved for connectivity / diagnostics
                } label: {
                    Image(systemName: "dot.radiowaves.left.and.right")
                        .font(.system(size: 20, weight: .regular))
                        .foregroundStyle(MarketTheme.onSurfaceVariant)
                        .frame(width: 36, height: 36)
                        .background {
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .fill(Color.white.opacity(0.04))
                        }
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 20)
        .frame(height: 56)
        .background {
            Rectangle()
                .fill(MarketTheme.topBarBackground)
                .background(.ultraThinMaterial)
        }
    }

    private var heroSection: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(alignment: .bottom) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("REAL-TIME FEED")
                        .font(.system(size: 10, weight: .bold))
                        .foregroundStyle(MarketTheme.primary)
                        .tracking(2)

                    Text("Market Overview")
                        .font(.system(size: 34, weight: .black))
                        .foregroundStyle(MarketTheme.onSurface)
                        .tracking(-1)
                }

                Spacer(minLength: 16)

                if viewModel.isConnected {
                    Button {
                        viewModel.stopFeed()
                    } label: {
                        HStack(spacing: 8) {
                            Image(systemName: "stop.fill")
                                .font(.system(size: 14, weight: .bold))
                            Text("Stop Feed")
                                .font(.system(size: 13, weight: .bold))
                        }
                        .foregroundStyle(MarketTheme.onSurface)
                        .padding(.horizontal, 18)
                        .padding(.vertical, 12)
                        .background {
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .fill(MarketTheme.surfaceContainerHigh)
                                .overlay {
                                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                                        .stroke(MarketTheme.outline.opacity(0.35), lineWidth: 0.5)
                                }
                        }
                    }
                    .buttonStyle(.plain)
                } else {
                    Button {
                        viewModel.startFeed()
                    } label: {
                        HStack(spacing: 8) {
                            Image(systemName: "play.fill")
                                .font(.system(size: 14, weight: .bold))
                            Text("Start Feed")
                                .font(.system(size: 13, weight: .bold))
                        }
                        .foregroundStyle(.white)
                        .padding(.horizontal, 22)
                        .padding(.vertical, 12)
                        .background {
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .fill(MarketTheme.primary)
                                .shadow(color: MarketTheme.primary.opacity(0.25), radius: 12, y: 4)
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .padding(.top, 16)
        .padding(.bottom, 32)
    }

    private var sortChips: some View {
        HStack(spacing: 12) {
            sortChip(title: "By Price", systemImage: "arrow.up.arrow.down", option: .price)
            sortChip(title: "By Change", systemImage: "chart.line.uptrend.xyaxis", option: .change)
            Spacer(minLength: 0)
            Button {
                showFilterHint = true
            } label: {
                HStack(spacing: 8) {
                    Image(systemName: "line.3.horizontal.decrease.circle")
                        .font(.system(size: 13, weight: .semibold))
                    Text("Filter")
                        .font(.system(size: 12, weight: .semibold))
                }
                .foregroundStyle(MarketTheme.onSurfaceVariant)
                .padding(.horizontal, 20)
                .padding(.vertical, 8)
                .background {
                    Capsule()
                        .fill(MarketTheme.surfaceContainerHigh)
                        .overlay {
                            Capsule()
                                .stroke(MarketTheme.outline.opacity(0.25), lineWidth: 0.5)
                        }
                }
            }
            .buttonStyle(.plain)
        }
        .padding(.bottom, 28)
    }

    private func sortChip(title: String, systemImage: String, option: StockListViewModel.SortOption) -> some View {
        let selected = viewModel.sortOption == option
        return Button {
            viewModel.sort(by: option)
        } label: {
            HStack(spacing: 8) {
                Image(systemName: systemImage)
                    .font(.system(size: 13, weight: .semibold))
                Text(title)
                    .font(.system(size: 12, weight: .semibold))
            }
            .foregroundStyle(selected ? Color.white : MarketTheme.onSurfaceVariant)
            .padding(.horizontal, 22)
            .padding(.vertical, 8)
            .background {
                Capsule()
                    .fill(selected ? MarketTheme.primary : MarketTheme.surfaceContainerHigh)
                    .shadow(color: selected ? MarketTheme.primary.opacity(0.15) : .clear, radius: 8, y: 2)
                    .overlay {
                        Capsule()
                            .stroke(selected ? Color.clear : MarketTheme.outline.opacity(0.25), lineWidth: 0.5)
                    }
            }
        }
        .buttonStyle(.plain)
    }

    private var featuredSection: some View {
        LazyVGrid(
            columns: [GridItem(.flexible(), spacing: 16), GridItem(.flexible(), spacing: 16)],
            spacing: 16
        ) {
            ForEach(featuredStocks) { stock in
                NavigationLink(value: stock.id) {
                    FeaturedSymbolCard(stock: stock)
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var featuredStocks: [Stock] {
        featuredOrder.compactMap { sym in viewModel.stocks.first { $0.symbol == sym } }
    }

    private var listStocks: [Stock] {
        let featured = Set(featuredOrder)
        return viewModel.stocks.filter { !featured.contains($0.symbol) }
    }

    private var constituentsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("MARKET CONSTITUENTS")
                .font(.system(size: 10, weight: .black))
                .foregroundStyle(Color(hex: 0x64748b))
                .tracking(3)
                .padding(.horizontal, 4)
                .padding(.top, 24)

            ForEach(listStocks) { stock in
                NavigationLink(value: stock.id) {
                    StockRowView(stock: stock)
                }
                .buttonStyle(.plain)
            }

            VStack(spacing: 14) {
                Text("VIEWING \(viewModel.stocks.count) OF 5,400 SYMBOLS")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundStyle(Color(hex: 0x64748b))
                    .tracking(2)
                    .padding(.top, 20)

                Button {
                    // Placeholder — pagination hook
                } label: {
                    Text("Load More Symbols")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundStyle(Color(hex: 0xcbd5e1))
                        .padding(.horizontal, 28)
                        .padding(.vertical, 10)
                        .background {
                            Capsule()
                                .fill(MarketTheme.surfaceContainerHigh.opacity(0.55))
                                .overlay {
                                    Capsule()
                                        .stroke(MarketTheme.outline.opacity(0.45), lineWidth: 0.5)
                                }
                        }
                }
                .buttonStyle(.plain)
            }
            .frame(maxWidth: .infinity)
            .padding(.bottom, 8)
        }
    }

    private var marketBottomNav: some View {
        HStack(spacing: 0) {
            ForEach(MainTab.allCases, id: \.self) { tab in
                bottomNavItem(tab)
            }
        }
        .padding(.horizontal, 24)
        .padding(.top, 12)
        .padding(.bottom, 8)
        .background {
            UnevenRoundedRectangle(
                topLeadingRadius: 20,
                bottomLeadingRadius: 0,
                bottomTrailingRadius: 0,
                topTrailingRadius: 20,
                style: .continuous
            )
            .fill(MarketTheme.topBarBackground)
            .background(.ultraThinMaterial)
            .ignoresSafeArea(edges: .bottom)
        }
    }

    private func bottomNavItem(_ tab: MainTab) -> some View {
        let selected = selectedTab == tab
        return Button {
            selectedTab = tab
        } label: {
            VStack(spacing: 4) {
                Image(systemName: tab.systemImage)
                    .font(.system(size: 22, weight: .medium))
                Text(tab.title)
                    .font(.system(size: 10, weight: .medium))
                    .tracking(0.6)
            }
            .foregroundStyle(selected ? MarketTheme.primary : MarketTheme.onSurfaceVariant)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
            .background {
                if selected {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(MarketTheme.primary.opacity(0.12))
                }
            }
        }
        .buttonStyle(.plain)
    }

    private func placeholderTab(title: String, subtitle: String) -> some View {
        VStack(spacing: 12) {
            topBar
            Spacer()
            Text(title)
                .font(.system(size: 28, weight: .black))
                .foregroundStyle(MarketTheme.onSurface)
            Text(subtitle)
                .font(.subheadline)
                .foregroundStyle(MarketTheme.onSurfaceVariant)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            Spacer()
        }
        .padding(.bottom, 88)
    }
}

// MARK: - Tabs

private enum MainTab: CaseIterable {
    case markets, portfolio, settings

    var title: String {
        switch self {
        case .markets: return "MARKETS"
        case .portfolio: return "PORTFOLIO"
        case .settings: return "SETTINGS"
        }
    }

    var systemImage: String {
        switch self {
        case .markets: return "chart.bar.xaxis"
        case .portfolio: return "wallet.pass"
        case .settings: return "gearshape"
        }
    }
}

#Preview {
    StockListView()
}
