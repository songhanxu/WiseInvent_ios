//
//  PortfolioView.swift
//  WiseInvest
//

import SwiftUI

struct PortfolioView: View {
    @StateObject private var viewModel = PortfolioViewModel()
    @State private var symbolInput: String = "AAPL"

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                TextField("输入股票代码，如 AAPL", text: $symbolInput)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                Button("分析") {
                    Task { await viewModel.analyze(symbol: symbolInput) }
                }
                .disabled(viewModel.isLoading)
            }

            if viewModel.isLoading {
                ProgressView("计算中…")
            }

            if let m = viewModel.metrics {
                VStack(alignment: .leading, spacing: 8) {
                    Text("波动率: \(String(format: "%.4f", m.volatility))")
                    Text("夏普比: \(String(format: "%.3f", m.sharpeRatio))")
                    Text("最大回撤: \(String(format: "%.2f%%", m.maxDrawdown * 100))")
                }
                .padding()
                .background(Color(.secondarySystemBackground))
                .cornerRadius(8)
            }

            Spacer()
        }
        .padding()
        .navigationTitle("投资组合")
    }
}

#Preview {
    NavigationView { PortfolioView() }
}


