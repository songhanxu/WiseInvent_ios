# WiseInvest iOS Demo

本文档介绍本 Demo 的实现结构、运行方式、单元测试与后续扩展方向。

## 项目结构

```
WiseInvest/
  WiseInvest/
    Analysis/           # 风险指标计算
    Models/             # 数据模型（Holding、Portfolio）
    Services/           # 数据与对话服务（Mock 可替换真实 API）
    ViewModels/         # 业务状态与逻辑
    Views/              # SwiftUI 界面（组合、对话、设置）
    RootView.swift      # Tab 栏导航入口
    Config.swift        # 配置读取（环境变量优先）
```

## 实现简介

- 风险分析：`RiskCalculator` 提供波动率、夏普比、最大回撤计算。
- 数据服务：`MockMarketDataService` 生成可重复伪数据，便于离线演示。
- 对话服务：`MockChatService` 返回示例化建议，可替换为 OpenAI/后端。
- MVVM：`PortfolioViewModel`、`ChatViewModel` 驱动 `PortfolioView` 与 `ChatView`。
- 导航：`RootView` 提供三页签（组合/对话/设置）。

## 运行指南

1. Xcode 14+ 打开 `WiseInvest.xcodeproj`
2. 选择 `WiseInvest` 方案，`⌘R` 直接运行
3. 首次如需 Swift Package 解析，使用 Xcode 菜单 File > Packages > Resolve

可选：在 Scheme 的 Run 环境变量中配置：

```
ALPHA_VANTAGE_API_KEY=your_key
OPENAI_API_KEY=your_key
WISEINVEST_BASE_URL=https://api.wiseinvest.com
```

## 单元测试

- 位置：`WiseInvestTests/AnalysisTests.swift`
- 覆盖：收益率序列、最大回撤与夏普比基本正确性
- 运行：Xcode `⌘U` 或 Test navigator 运行全部测试

## 后续开发方向

- 实接后端：将 `MockMarketDataService`/`MockChatService` 替换为真实实现（URLSession + Codable）。
- Charts 可视化：引入 `Charts` 展示收益曲线、分布与回撤图。
- Siri/Widget/Watch：增量模块化集成，解耦数据层复用。
- 安全与隐私：使用 Keychain 存储敏感令牌；开启 ATS 与 TLS 配置校验。
- Core Data/CloudKit：持仓与会话历史持久化与云同步。

## 注意事项

- 本 Demo 不包含真实金融建议；仅供技术演示。
- API Key 切勿硬编码于仓库，使用环境变量或 Keychain。


