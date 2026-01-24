//
//  StockListView.swift
//  StockLine
//
//  Created by Nabeel Mehfooz Ahmed on 25/11/25.
//

import SwiftUI

struct StockListView: View {
    @StateObject private var stockViewModel = StockViewModel()
    
    var body: some View {
        NavigationStack {
            List(stockViewModel.stocks.sorted(by: { ($0.price ?? 0.0) > ($1.price ?? 0.0) }), id: \.self) { stock in
                NavigationLink(destination: StockDetailsView(stock: stock)) {
                    StockListCell(
                        name: stock.name ?? "Stock",
                        price: stock.price ?? 0.0,
                        change: stock.change ?? 0.0
                    )
                }
            }
            .navigationTitle("StockLine")
        }
    }
}
