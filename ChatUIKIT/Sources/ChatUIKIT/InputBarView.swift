// The Swift Programming Language
// https://docs.swift.org/swift-book
// InputBarView.swift

import SwiftUI

public struct InputBarView: View {
    @Binding var currentMessage: String
    public var onSend: () -> Void

    public init(currentMessage: Binding<String>, onSend: @escaping () -> Void) {
        self._currentMessage = currentMessage
        self.onSend = onSend
    }

    public var body: some View {
        HStack {
            TextField("Type a message...", text: $currentMessage)
                .textFieldStyle(RoundedBorderTextFieldStyle())

            Button(action: {
                if !currentMessage.trimmingCharacters(in: .whitespaces).isEmpty {
                    onSend()
                }
            }) {
                Image(systemName: "paperplane.fill")
                    .foregroundColor(.blue)
            }
        }
        .padding()
    }
}
