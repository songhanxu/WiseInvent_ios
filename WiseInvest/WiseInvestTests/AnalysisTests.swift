//
//  AnalysisTests.swift
//  WiseInvestTests
//

import XCTest
@testable import WiseInvest

final class AnalysisTests: XCTestCase {
    func testDailyReturns() throws {
        let prices: [Double] = [100, 105, 102.9]
        let r = RiskCalculator.dailyReturns(prices: prices)
        XCTAssertEqual(r.count, 2)
        XCTAssert(abs(r[0] - 0.05) < 1e-8)
        XCTAssert(abs(r[1] - (-0.02)) < 1e-8, "Expected approx -0.02 got \(r[1])")
    }

    func testMaxDrawdown() throws {
        // 峰值100后跌到80，回撤为20%
        let prices: [Double] = [90, 100, 95, 80, 85]
        let mdd = RiskCalculator.maxDrawdown(prices: prices)
        XCTAssert(abs(mdd - 0.2) < 1e-8)
    }

    func testSharpeNonZero() throws {
        let prices = stride(from: 100.0, to: 110.0, by: 1.0).map { $0 }
        let metrics = RiskCalculator.computeMetrics(prices: prices)
        XCTAssert(metrics.sharpeRatio >= 0)
    }
}


