//
//  StockDetailsView.swift
//  StockLine
//
//  Created by Nabeel Mehfooz Ahmed on 24/01/26.
//

import SwiftUI

struct StockDetailsView: View {
    var stock: StockModel
    var body: some View {
        VStack {
            Text("$\(stock.price ?? 0.0, specifier: "%.2f")")
            Spacer().frame(height: 20)
                        
            HStack {
                Text("$\(stock.change ?? 0.0, specifier: "%.2f")")
                stock.change?.sign == .plus ? Image(systemName: "arrow.up").foregroundStyle(.green) : Image(systemName: "arrow.down").foregroundStyle(.red)
            }
        }
        .navigationTitle(stock.name ?? "Stock")
    }
}
