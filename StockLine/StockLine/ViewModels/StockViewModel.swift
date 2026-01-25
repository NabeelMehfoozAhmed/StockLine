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
    @Published var selectedStock: StockModel?
    
    var stockId: Int?
    
    private var cancellables = Set<AnyCancellable>()
    private var stocksTimer: Timer?
    private var mockStocks: [StockModel] = []
    private var selectedMockStock: StockModel?
    
    init(stockId: Int?) {
        self.stockId = stockId
    }

    deinit {
        stocksTimer?.invalidate()
    }
    
    func startObserving() {
        stopObserving()
        
        WebSocketManager.shared.messageSubject
            .receive(on: DispatchQueue.main)
            .sink { [weak self] newStocks in
                if self?.stockId != nil {
                    self?.selectedStock = newStocks.first
                } else {
                    self?.stocks = newStocks
                }
            }
            .store(in: &cancellables)
        
        fetchStocks()
    }
    
    func stopObserving() {
        stocksTimer?.invalidate()
        cancellables.removeAll()
    }

    private func fetchStocks() {
        if stockId != nil {
            selectedMockStock = loadStocks().filter({$0.id == stockId!}).first
        } else {
            mockStocks = loadStocks()
        }

        stocksTimer = Timer.scheduledTimer(withTimeInterval: 0.2, repeats: true) { [weak self] _ in
            self?.sendStocks()
        }
    }

    private func sendStocks() {
        if let sendStocks = calculatedStocks() {
            WebSocketManager.shared.sendData(sendStocks)
        }
    }

    private func calculatedStocks() -> [StockModel]? {
        var calculatedStocks: [StockModel] = []
        
        if stockId != nil {
            guard selectedMockStock != nil else { return nil }
            return [calculateStock(id: selectedMockStock?.id ?? 0, name: selectedMockStock?.name ?? "Stock", price: selectedMockStock?.price ?? 0)]
        } else {
            for stock in mockStocks {
                let calculatedStock = calculateStock(id: stock.id ?? 0, name: stock.name ?? "Stock", price: stock.price ?? 0)
                calculatedStocks.append(calculatedStock)
            }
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
    
    func calculateStock(id: Int, name: String, price: Double) -> StockModel {
        let change = getRandomChange(forPrice: price)
        let newPrice = price + change
        return StockModel(id: id, name: name, price: newPrice, change: change)
    }
}
