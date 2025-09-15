//
//  RootView.swift
//  WiseInvest
//

import SwiftUI

struct RootView: View {
    var body: some View {
        TabView {
            NavigationView { PortfolioView() }
                .tabItem { Label("组合", systemImage: "chart.line.uptrend.xyaxis") }

            NavigationView { ChatView() }
                .tabItem { Label("对话", systemImage: "message.fill") }

            NavigationView { SettingsView() }
                .tabItem { Label("设置", systemImage: "gearshape") }
        }
    }
}

#Preview {
    RootView()
}


