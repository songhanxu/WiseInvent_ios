//
//  Portfolio.swift
//  WiseInvest
//

import Foundation

struct Portfolio: Identifiable, Hashable {
    let id: UUID
    var name: String
    var holdings: [Holding]

    init(id: UUID = UUID(), name: String = "我的投资组合", holdings: [Holding] = []) {
        self.id = id
        self.name = name
        self.holdings = holdings
    }
}


