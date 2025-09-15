//
//  PortfolioViewModel.swift
//  WiseInvest
//

import Foundation

@MainActor
final class PortfolioViewModel: ObservableObject {
    @Published var portfolio: Portfolio
    @Published var metrics: RiskMetrics?
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private let marketService: MarketDataProviding

    init(portfolio: Portfolio = Portfolio(), marketService: MarketDataProviding = MockMarketDataService()) {
        self.portfolio = portfolio
        self.marketService = marketService
    }

    func analyze(symbol: String) async {
        isLoading = true
        defer { isLoading = false }
        do {
            let prices = try await marketService.fetchHistoricalPrices(symbol: symbol, days: 120)
            let m = RiskCalculator.computeMetrics(prices: prices)
            self.metrics = m
        } catch {
            self.errorMessage = error.localizedDescription
        }
    }
}


