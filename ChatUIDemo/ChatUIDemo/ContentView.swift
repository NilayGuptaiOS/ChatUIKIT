//
//  ContentView.swift
//  ChatUIDemo
//
//  Created by deq on 08/08/25.
//

import SwiftUI
import ChatUIKIT

struct ContentView: View {
    @State private var messages: [Message] = [
        Message(text: "Hello!", sender: .other),
        Message(text: "Hi, how are you?", sender: .user)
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

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
