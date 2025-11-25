//
//  StockListCell.swift
//  StockLine
//
//  Created by Nabeel Mehfooz Ahmed on 25/11/25.
//

import SwiftUI

struct StockListCell: View {
    var stockName: String
    
    var body: some View {
        VStack {
            Text(stockName)
        }
    }
}

#Preview {
    StockListCell(stockName: "")
}
