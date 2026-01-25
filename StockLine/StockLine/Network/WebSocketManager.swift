//
//  WebSocketManager.swift
//  StockLine
//
//  Created by Nabeel Mehfooz Ahmed on 06/12/25.
//

import Foundation
import Combine

class WebSocketManager: ObservableObject {
    static let shared = WebSocketManager()
    
    @Published var isConnected = false
    
    private var webSocketTask: URLSessionWebSocketTask?
    private var cancellables = Set<AnyCancellable>()

    let messageSubject = PassthroughSubject<[StockModel], Never>()

    func connect() {
        guard let URL = URL(string: "wss://echo.websocket.org") else { return }
        let session = URLSession(configuration: .default)
        webSocketTask = session.webSocketTask(with: URL)
        webSocketTask?.resume()
        listenForMessages()
        isConnected = true
    }
    
    func disconnect() {
        webSocketTask?.cancel(with: .goingAway, reason: nil)
        isConnected = false
    }

    func sendData(_ stock: [StockModel]) {
        if let jsonData = try? JSONEncoder().encode(stock) {
            let data = URLSessionWebSocketTask.Message.data(jsonData)
            webSocketTask?.send(data) { error in
                if let error = error {
                    print("WebSocket send error: \(error)")
                }
            }
        }
    }

    private func listenForMessages() {
        webSocketTask?.receive { [weak self] result in
            guard let self = self else { return }
            
            switch result {
            case .failure(let error):
                print("WebSocket receive error: \(error)")
                
            case .success(let message):
                self.handleIncomingMessage(message)
                
                // catch the next message
                self.listenForMessages()
            }
        }
    }

    private func handleIncomingMessage(_ data: URLSessionWebSocketTask.Message) {
        if case .data(let data) = data {
            do {
                let decodedMessage = try JSONDecoder().decode([StockModel].self, from: data)
                self.messageSubject.send(decodedMessage)
            } catch {
                print("Decoding error: \(error)")
            }
        }
    }
}
