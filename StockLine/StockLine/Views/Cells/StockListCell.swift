//
//  StockListCell.swift
//  StockLine
//
//  Created by Nabeel Mehfooz Ahmed on 25/11/25.
//

import SwiftUI

struct StockListCell: View {
    var name: String
    var price: Double
    var change: Double
    
    var body: some View {
        HStack {
            Text(name)
            Spacer()
            Text("$\(price, specifier: "%.2f")")
            Spacer().frame(width: 10)
            Text("$\(change, specifier: "%.2f")")
            change.sign == .plus ? Image(systemName: "arrow.up").foregroundStyle(.green) : Image(systemName: "arrow.down").foregroundStyle(.red)
        }
    }
}
