# RealTimeStockTracker
A SwiftUI iOS application that displays real-time price updates for multiple stock symbols using WebSocket connectivity.
## Overview
RealTimeStockTracker is a modern iOS app built with SwiftUI that demonstrates real-time data streaming, clean architecture patterns, and responsive UI design. The app connects to a WebSocket echo server to simulate live market data feeds for 25 stock symbols.
## Features
### Core Functionality
- **Live Price Tracking**: Real-time price updates for 25 stock symbols (AAPL, GOOG, TSLA, NVDA, etc.)
- **WebSocket Integration**: Connects to `wss://ws.postman-echo.com/raw` for message echo simulation
- **Dual Sorting Options**: Sort stocks by Price or by Price Change (descending order)
- **Connection Control**: Start/Stop feed button to control WebSocket connectivity
- **Connection Status Indicator**: Visual indicator showing connected/disconnected state
- **Symbol Detail Screen**: Detailed view for each stock with real-time updates
## Architecture
The project follows **MVVM (Model-View-ViewModel)** architecture with clear separation of concerns:
```
RealTimeStockTracker/
├── App/
│   └── StockPulseApp.swift           # App entry point
├── Models/
│   └── Stock.swift                   # Stock data model
├── ViewModels/
│   ├── StockListViewModel.swift      # Main list business logic
│   └── StockDetailViewModel.swift    # Detail screen logic
├── Views/
│   ├── StockListView.swift           # Main market screen
│   ├── StockDetailView.swift         # Symbol detail screen
│   ├── StockRowView.swift            # List row component
│   └── FeaturedSymbolCard.swift      # Featured card component
├── Services/
│   └── WebSocketManager.swift        # WebSocket connection handler
├── Theme/
│   └── MarketTheme.swift             # Design system & colors
└── Tests/
    ├── StockListViewModelTests.swift # ViewModel unit tests
    └── SortingTests.swift            # Sorting functionality tests
```

