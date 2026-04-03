//
//  WebSocketManager.swift
//  RealTimeStockTracker
//
//  Created by Fazil P on 03/04/2026.
//

import Foundation

final class WebSocketManager {

    var onMessageReceived: ((String) -> Void)?

    private var webSocket: URLSessionWebSocketTask?

    func connect() {
        let url = URL(string: "wss://ws.postman-echo.com/raw")!
        webSocket = URLSession.shared.webSocketTask(with: url)
        webSocket?.resume()
        receive()
    }

    func disconnect() {
        webSocket?.cancel(with: .goingAway, reason: nil)
    }

    func send(message: String) {
        webSocket?.send(.string(message)) { error in
            if let error {
                print("Send error:", error)
            }
        }
    }

    private func receive() {
        webSocket?.receive { [weak self] result in
            switch result {
            case .success(let message):
                if case let .string(text) = message {
                    self?.onMessageReceived?(text)
                }
                self?.receive()
            case .failure(let error):
                print("Receive error:", error)
            }
        }
    }
}


