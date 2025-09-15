//
//  ChatViewModel.swift
//  WiseInvest
//

import Foundation

@MainActor
final class ChatViewModel: ObservableObject {
    @Published var messages: [ChatMessage] = []
    @Published var input: String = ""
    @Published var isSending: Bool = false

    private let chatService: ChatProviding

    init(chatService: ChatProviding = MockChatService()) {
        self.chatService = chatService
    }

    func send() async {
        guard !input.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
        let userMsg = ChatMessage(role: .user, content: input)
        messages.append(userMsg)
        let text = input
        input = ""
        isSending = true
        defer { isSending = false }
        do {
            let reply = try await chatService.send(message: text)
            messages.append(reply)
        } catch {
            messages.append(ChatMessage(role: .assistant, content: "发送失败：\(error.localizedDescription)"))
        }
    }
}


