//
//  MarketDataService.swift
//  WiseInvest
//

import Foundation

protocol MarketDataProviding {
    func fetchHistoricalPrices(symbol: String, days: Int) async throws -> [Double]
    func fetchQuote(symbol: String) async throws -> Double
}

final class MockMarketDataService: MarketDataProviding {
    func fetchHistoricalPrices(symbol: String, days: Int) async throws -> [Double] {
        // 生成可重复的伪数据（正弦 + 噪声）
        let base: Double = symbol.hashValue.magnitude % 50 == 0 ? 150 : 100
        var prices: [Double] = []
        prices.reserveCapacity(days)
        for i in 0..<days {
            let t = Double(i) / 10.0
            let noise = Double.random(in: -1.0...1.0)
            let price = max(5.0, base + 10.0 * sin(t) + noise)
            prices.append(price)
        }
        return prices
    }

    func fetchQuote(symbol: String) async throws -> Double {
        let series = try await fetchHistoricalPrices(symbol: symbol, days: 1)
        return series.last ?? 100
    }
}


