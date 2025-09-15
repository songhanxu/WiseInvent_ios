//
//  RiskMetrics.swift
//  WiseInvest
//

import Foundation

struct RiskMetrics {
    let volatility: Double
    let sharpeRatio: Double
    let maxDrawdown: Double
}

enum RiskCalculator {
    static func dailyReturns(prices: [Double]) -> [Double] {
        guard prices.count > 1 else { return [] }
        var returns: [Double] = []
        returns.reserveCapacity(prices.count - 1)
        for i in 1..<prices.count {
            let r = (prices[i] - prices[i - 1]) / prices[i - 1]
            returns.append(r)
        }
        return returns
    }

    static func mean(_ values: [Double]) -> Double {
        guard !values.isEmpty else { return 0 }
        return values.reduce(0, +) / Double(values.count)
    }

    static func stddev(_ values: [Double]) -> Double {
        guard values.count > 1 else { return 0 }
        let m = mean(values)
        let variance = values.reduce(0) { $0 + pow($1 - m, 2) } / Double(values.count - 1)
        return sqrt(variance)
    }

    static func maxDrawdown(prices: [Double]) -> Double {
        guard !prices.isEmpty else { return 0 }
        var peak = prices[0]
        var maxDD: Double = 0
        for p in prices {
            if p > peak { peak = p }
            let dd = (p - peak) / peak
            if dd < maxDD { maxDD = dd }
        }
        return abs(maxDD)
    }

    static func sharpeRatio(returns: [Double], riskFreeRateDaily: Double = 0.0) -> Double {
        guard !returns.isEmpty else { return 0 }
        let excess = returns.map { $0 - riskFreeRateDaily }
        let meanExcess = mean(excess)
        let vol = stddev(excess)
        guard vol != 0 else { return 0 }
        return meanExcess / vol
    }

    static func computeMetrics(prices: [Double]) -> RiskMetrics {
        let rets = dailyReturns(prices: prices)
        let vol = stddev(rets)
        let sharpe = sharpeRatio(returns: rets)
        let mdd = maxDrawdown(prices: prices)
        return RiskMetrics(volatility: vol, sharpeRatio: sharpe, maxDrawdown: mdd)
    }
}


