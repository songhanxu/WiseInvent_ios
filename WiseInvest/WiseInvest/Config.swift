//
//  Config.swift
//  WiseInvest
//
//  自动生成的配置示例文件。实际密钥请使用安全方式注入。
//

import Foundation

struct APIConfig {
    static let alphaVantageKey: String = ProcessInfo.processInfo.environment["ALPHA_VANTAGE_API_KEY"] ?? "YOUR_ALPHA_VANTAGE_KEY"
    static let openAIKey: String = ProcessInfo.processInfo.environment["OPENAI_API_KEY"] ?? "YOUR_OPENAI_KEY"
    static let baseURL: String = ProcessInfo.processInfo.environment["WISEINVEST_BASE_URL"] ?? "https://api.wiseinvest.com"
}


