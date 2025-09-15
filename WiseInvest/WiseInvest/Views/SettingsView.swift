//
//  SettingsView.swift
//  WiseInvest
//

import SwiftUI

struct SettingsView: View {
    var body: some View {
        Form {
            Section(header: Text("API 配置")) {
                HStack { Text("AlphaVantage"); Spacer(); Text(APIConfig.alphaVantageKey.isEmpty ? "未配置" : "已配置").foregroundColor(.secondary) }
                HStack { Text("OpenAI"); Spacer(); Text(APIConfig.openAIKey.isEmpty ? "未配置" : "已配置").foregroundColor(.secondary) }
                HStack { Text("Base URL"); Spacer(); Text(APIConfig.baseURL).foregroundColor(.secondary) }
            }

            Section(header: Text("关于")) {
                Text("慧投 WiseInvest Demo")
                Text("仅用于演示与开发验证")
            }
        }
        .navigationTitle("设置")
    }
}

#Preview {
    NavigationView { SettingsView() }
}


