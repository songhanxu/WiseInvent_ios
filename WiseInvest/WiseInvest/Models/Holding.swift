//
//  Holding.swift
//  WiseInvest
//

import Foundation

struct Holding: Identifiable, Hashable {
    let id: UUID
    let symbol: String
    var quantity: Double
    var averageCost: Double

    init(id: UUID = UUID(), symbol: String, quantity: Double, averageCost: Double) {
        self.id = id
        self.symbol = symbol.uppercased()
        self.quantity = quantity
        self.averageCost = averageCost
    }
}


