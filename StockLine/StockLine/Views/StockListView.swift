//
//  StockListView.swift
//  StockLine
//
//  Created by Nabeel Mehfooz Ahmed on 25/11/25.
//

import SwiftUI

struct StockListView: View {
    var stockViewModel: StockViewModel = StockViewModel()
    @State private var viewDidLoad = false
    
    var body: some View {
        List(stockViewModel.stockList, id:\.self) { stock in
            StockListCell(stockName: stock.stockName ?? "No Name")
        }
        .onAppear {
            guard !viewDidLoad else { return }
            viewDidLoad.toggle()
            stockViewModel.connectToWebSocket()
        }
    }
}

#Preview {
    StockListView()
}
