# StockLine
StockLine is a mocked financial tracking application built with SwiftUI, Combine and WebSockets. It provides mocked price updates using reactive MVVM architecture.

Features
Mocked Ticker Feed: Real stock prices delivered via URLSessionWebSocketTask and change is price is generated using random range.

Intelligent Connection Management:
Auto-connects when the app is active.
Gracefully disconnects (.goingAway) when the app enters the background to save battery.
Manual Start/Stop toggle in the UI.
Visual Status Indicators: Real-time connection status (🟢 Connected / 🔴 Disconnected) displayed in the navigation bar.


Tech Stack
Framework: SwiftUI (iOS 17+)
Concurrency: Combine for reactive programming
Networking: URLSession WebSocket
Architecture: MVVM (Model-View-ViewModel)


Project Structure
StockListView.swift: The main entry point featuring a sorted list of live stock tickers.
StockDetailsView.swift: Detailed view for a specific stock with live-updating metrics.
StockViewModel.swift: Manages the data pipeline, filtering, and observation lifecycle.
WebSocketManager.swift: Handles the raw socket connection, pings, and lifecycle events.
