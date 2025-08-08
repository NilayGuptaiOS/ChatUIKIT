// The Swift Programming Language
// https://docs.swift.org/swift-book
// ChatListView.swift

import SwiftUI

public struct ChatListView: View {
    @Binding var messages: [Message]

    public init(messages: Binding<[Message]>) {
        self._messages = messages
    }

    public var body: some View {
        ScrollViewReader { scrollViewProxy in
            ScrollView {
                LazyVStack {
                    ForEach(messages) { message in
                        MessageBubbleView(message: message)
                            .id(message.id)
                    }
                }
            }
            .onChange(of: messages.count) { _ in
                if let last = messages.last {
                    withAnimation {
                        scrollViewProxy.scrollTo(last.id, anchor: .bottom)
                    }
                }
            }
        }
    }
}
