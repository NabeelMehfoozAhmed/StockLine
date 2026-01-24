//
//  WebSocketManager.swift
//  StockLine
//
//  Created by Nabeel Mehfooz Ahmed on 06/12/25.
//

import Foundation
import Combine

class WebSocketManager: ObservableObject {
    private var webSocketTask: URLSessionWebSocketTask?
    private var cancellables = Set<AnyCancellable>()
    
    let messageSubject = PassthroughSubject<[StockModel], Never>()
    
    init(url: URL) {
        let session = URLSession(configuration: .default)
        self.webSocketTask = session.webSocketTask(with: url)
    }
    
    func connect() {
        webSocketTask?.resume()
        listenForMessages()
    }
    
    func disconnect() {
        webSocketTask?.cancel(with: .goingAway, reason: nil)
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
