//
//  ChatView.swift
//  WiseInvest
//

import SwiftUI

struct ChatView: View {
    @StateObject private var viewModel = ChatViewModel()

    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 12) {
                    ForEach(viewModel.messages) { msg in
                        HStack {
                            if msg.role == .assistant { Spacer(minLength: 0) }
                            Text(msg.content)
                                .padding(10)
                                .background(msg.role == .user ? Color.blue.opacity(0.15) : Color.green.opacity(0.15))
                                .cornerRadius(10)
                            if msg.role == .user { Spacer(minLength: 0) }
                        }
                    }
                }
                .padding()
            }

            HStack {
                TextField("请输入问题…", text: $viewModel.input)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                Button(action: { Task { await viewModel.send() } }) {
                    Image(systemName: viewModel.isSending ? "hourglass" : "paperplane.fill")
                }
                .disabled(viewModel.isSending)
            }
            .padding()
        }
        .navigationTitle("AI 对话")
    }
}

#Preview {
    NavigationView { ChatView() }
}


