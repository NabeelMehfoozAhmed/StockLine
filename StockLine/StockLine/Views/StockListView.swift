//
//  StockListView.swift
//  StockLine
//
//  Created by Nabeel Mehfooz Ahmed on 25/11/25.
//

import SwiftUI

struct StockListView: View {
    var stockViewModel: StockViewModel = StockViewModel()
    
    var body: some View {
        List(stockViewModel.stockList, id:\.self) { stock in
            StockListCell(stockName: stock.stockName ?? "No Name")
        }
    }
}

#Preview {
    StockListView()
}
