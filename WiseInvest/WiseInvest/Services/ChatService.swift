//
//  ChatService.swift
//  WiseInvest
//

import Foundation

struct ChatMessage: Identifiable, Hashable {
    enum Role { case user, assistant }
    let id: UUID
    let role: Role
    let content: String

    init(id: UUID = UUID(), role: Role, content: String) {
        self.id = id
        self.role = role
        self.content = content
    }
}

protocol ChatProviding {
    func send(message: String) async throws -> ChatMessage
}

final class MockChatService: ChatProviding {
    func send(message: String) async throws -> ChatMessage {
        // 简单规则：返回固定建议，模拟AI对话
        let reply = "基于您的问题，建议分散化持仓，关注波动与相关性，保持理性。"
        return ChatMessage(role: .assistant, content: reply)
    }
}


