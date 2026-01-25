//
//  StockListView.swift
//  StockLine
//
//  Created by Nabeel Mehfooz Ahmed on 25/11/25.
//

import SwiftUI

struct StockListView: View {
    @StateObject private var stockViewModel: StockViewModel
    @ObservedObject private var socketManager = WebSocketManager.shared
    
    init(stockId: Int?) {
        _stockViewModel = StateObject(wrappedValue: StockViewModel(stockId: stockId))
    }
    
    var body: some View {
        NavigationStack {
            List(stockViewModel.stocks.sorted(by: { ($0.price ?? 0.0) > ($1.price ?? 0.0) }), id: \.id) { stock in
                NavigationLink(value: stock.id ?? 0) {
                    StockListCell(
                        name: stock.name ?? "Stock",
                        price: stock.price ?? 0.0,
                        change: stock.change ?? 0.0
                    )
                }
            }
            .navigationDestination(for: Int.self) { id in
                StockDetailsView(stockId: id)
                    .onAppear { stockViewModel.stopObserving() }
                    .onDisappear { stockViewModel.startObserving() }
            }
            .navigationTitle("StockLine")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    HStack(spacing: 5) {
                        Text(socketManager.isConnected ? "Connected" : "Disconnected")
                            .foregroundColor(socketManager.isConnected ? .green : .red)
                            .frame(width: 120, height: 10)
                        Circle()
                            .fill(socketManager.isConnected ? .green : .red)
                            .frame(width: 15, height: 15)
                    }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {
                        if socketManager.isConnected {
                            socketManager.disconnect()
                        } else {
                            socketManager.connect()
                        }
                    }) {
                        Text(socketManager.isConnected ? "Stop Feed" : "Start Feed")
                            .fontWeight(.bold)
                            .foregroundColor(socketManager.isConnected ? .red : .blue)
                    }
                }
            }
        }
        .onAppear { stockViewModel.startObserving() }
    }
}
