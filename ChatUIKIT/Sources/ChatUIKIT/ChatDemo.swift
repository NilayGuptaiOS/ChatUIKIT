// The Swift Programming Language
// https://docs.swift.org/swift-book
// ChatDemo.swift

import SwiftUI
import ChatUIKIT

struct ChatDemo: View {
    @State private var messages: [Message] = [
        Message(text: "Hello!", sender: .other),
        Message(text: "Hi there!", sender: .user)
    ]
    @State private var currentText = ""

    var body: some View {
        VStack {
            ChatListView(messages: $messages)
            InputBarView(currentMessage: $currentText) {
                let newMessage = Message(text: currentText, sender: .user)
                messages.append(newMessage)
                currentText = ""
            }
        }
    }
}

#Preview {
    ChatDemo()
}
