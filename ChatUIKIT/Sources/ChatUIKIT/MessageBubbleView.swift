import SwiftUI

public struct MessageBubbleView: View {
    public let message: Message

    public init(message: Message) {
        self.message = message
    }

    public var body: some View {
        HStack {
            if message.sender == .user {
                Spacer()
            }

            Text(message.text)
                .padding(10)
                .background(
                    message.sender == .user
                    ? Color.blue
                    : Color(UIColor.secondarySystemBackground)
                )
                .foregroundColor(
                    message.sender == .user
                    ? .white
                    : .primary
                )
                .cornerRadius(16)
                .frame(
                    maxWidth: 250,
                    alignment: message.sender == .user ? .trailing : .leading
                )
                .transition(
                    .move(edge: message.sender == .user ? .trailing : .leading)
                        .combined(with: .opacity)
                )
                .animation(.easeInOut, value: message.text)

            if message.sender == .other {
                Spacer()
            }
        }
        .padding(message.sender == .user ? .trailing : .leading)
        .padding(.vertical, 4)
    }
}
