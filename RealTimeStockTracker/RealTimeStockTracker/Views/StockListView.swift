//
//  StockListView.swift
//  RealTimeStockTracker
//
//  Created by Fazil P on 03/04/2026.
//

import SwiftUI

struct StockListView: View {
    @StateObject private var viewModel = StockListViewModel()

    var body: some View {
        NavigationStack {
            VStack {
                HStack {
                    Circle()
                        .fill(viewModel.isConnected ? Color.green : Color.red)
                        .frame(width: 10, height: 10)
                    Text(viewModel.isConnected ? "Connected" : "Disconnected")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Spacer()
                    
                    Button(viewModel.isConnected ? "Stop" : "Start") {
                        if viewModel.isConnected {
                            viewModel.stopFeed()
                        } else {
                            viewModel.startFeed()
                        }
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(viewModel.isConnected ? .red : .green)
                }
                .padding(.horizontal)
                
                List(viewModel.stocks) { stock in
                    NavigationLink(destination: StockDetailView(viewModel: viewModel, stock: stock)) {
                        StockRowView(stock: stock)
                    }
                }
            }
            .navigationTitle("StockPulse")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Menu("Sort") {
                        Button("By Price") {
                            viewModel.sort(by: .price)
                        }
                        Button("By Change") {
                            viewModel.sort(by: .change)
                        }
                    }
                }
            }
            .onAppear { viewModel.startFeed() }
            .onDisappear { viewModel.stopFeed() }
        }
    }
}

#Preview {
    StockListView()
}


