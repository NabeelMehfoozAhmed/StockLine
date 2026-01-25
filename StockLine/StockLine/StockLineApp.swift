//
//  StockLineApp.swift
//  StockLine
//
//  Created by Nabeel Mehfooz Ahmed on 25/11/25.
//

import SwiftUI

@main
struct StockLineApp: App {
    @Environment(\.scenePhase) var scenePhase

    var body: some Scene {
        WindowGroup {
            StockListView(stockId: nil)
        }
        .onChange(of: scenePhase) { newPhase in
            switch newPhase {
            case .active:
                WebSocketManager.shared.connect()
            case .background:
                WebSocketManager.shared.disconnect()
            default: break
            }
        }
    }
    
}
