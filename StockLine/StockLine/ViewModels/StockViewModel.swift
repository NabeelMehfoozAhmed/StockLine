//
//  StockViewModel.swift
//  StockLine
//
//  Created by Nabeel Mehfooz Ahmed on 25/11/25.
//
import Foundation
import SwiftUI
import Combine

class StockViewModel: ObservableObject {
    @Published var stocks: [StockModel] = []

    private var webSocketManager: WebSocketManager?
    private var cancellables = Set<AnyCancellable>()
    private var stocksTimer: Timer?
    private var mockStocks: [StockModel] = []
    
    init() {
        guard let url = URL(string: "wss://echo.websocket.org") else {
            print("Invalid WebSocket URL")
            webSocketManager = nil
            return
        }

        webSocketManager = WebSocketManager(url: url)
        webSocketManager?.messageSubject
            .receive(on: DispatchQueue.main)
            .sink { [weak self] newStocks in
                self?.stocks = newStocks
            }
            .store(in: &cancellables)
            
        webSocketManager?.connect()
        fetchStocks()
    }

    deinit {
        stocksTimer?.invalidate()
        webSocketManager?.disconnect()
    }
    
    private func fetchStocks() {
        mockStocks = loadStocks()
        stocksTimer = Timer.scheduledTimer(withTimeInterval: 0.2, repeats: true) { [weak self] _ in
            self?.sendStocks()
        }
    }

    private func sendStocks() {
        let sendStocks = calculatedStocks()
        webSocketManager?.sendData(sendStocks)
    }

    private func calculatedStocks() -> [StockModel] {
        var calculatedStocks: [StockModel] = []
        for stock in mockStocks {
            let change = getRandomChange(forPrice: stock.price ?? 0.0)
            let newPrice = (stock.price ?? 0.0) + change
            calculatedStocks.append(StockModel(name: stock.name, price: newPrice, change: change))
        }
       return calculatedStocks
    }

    private func getRandomChange(forPrice price: Double) -> Double {
        let volatility = 0.001
        let maxChange = price * volatility
        return Double.random(in: -maxChange...maxChange)
    }

    func loadStocks() -> [StockModel] {
        guard let url = Bundle.main.url(forResource: "Stocks", withExtension: "json") else {
            print("Json file not found")
            return []
        }
        
        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            let loadStocks = try decoder.decode([StockModel].self, from: data)
            return loadStocks
        } catch {
            print("Error decoding JSON: \(error)")
            return []
        }
    }
}
