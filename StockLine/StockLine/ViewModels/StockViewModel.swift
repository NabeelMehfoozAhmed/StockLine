//
//  StockViewModel.swift
//  StockLine
//
//  Created by Nash on 25/11/25.
//
import Foundation

struct StockViewModel {
    var stockList: [StockModel] = [StockModel(stockName: "Google"),
                                   StockModel(stockName: "Apple")]
    var webSocketManager: WebSocketManager = WebSocketManager()
    
    func connectToWebSocket() {
        if let url = URL(string: "wss://ws.postman-echo.com/raw") {
            webSocketManager.connect(url: url)
        }
    }
}
