//
//  StockDetailsView.swift
//  StockLine
//
//  Created by Nabeel Mehfooz Ahmed on 24/01/26.
//

import SwiftUI

struct StockDetailsView: View {
    @StateObject private var stockViewModel: StockViewModel

    init(stockId: Int?) {
        _stockViewModel = StateObject(wrappedValue: StockViewModel(stockId: stockId))
    }

    var body: some View {
        VStack {
            Text("$\(stockViewModel.selectedStock?.price ?? 0.0, specifier: "%.2f")")
            Spacer().frame(height: 20)
                        
            HStack {
                Text("$\(stockViewModel.selectedStock?.change ?? 0.0, specifier: "%.2f")")
                stockViewModel.selectedStock?.change?.sign == .plus ? Image(systemName: "arrow.up").foregroundStyle(.green) : Image(systemName: "arrow.down").foregroundStyle(.red)
            }
        }
        .navigationTitle(stockViewModel.selectedStock?.name ?? "Stock")
        .onAppear { stockViewModel.startObserving() }
        .onDisappear { stockViewModel.stopObserving() }
    }
}
