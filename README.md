📦 ChatUIKIT – SwiftUI Chat Interface Kit
A lightweight and customizable SwiftUI chat UI framework for iOS, designed for rapid integration and beautiful messaging interfaces.
Includes message bubbles, alignment, transitions, and full dark mode support out of the box.

✨ Features
💬 Chat bubbles with automatic sender alignment

🎨 Dark & light mode support

🧩 Modular components (Message, MessageBubbleView, ChatView)

🔧 Easy to customize bubble colors, fonts, and spacing

✅ Compatible with Swift Package Manager

🚀 Getting Started
1. Install via Swift Package Manager
swift
Copy
Edit
.package(url: "https://github.com/yourusername/ChatUIKIT.git", from: "1.0.0")
2. Use in Your App
swift
Copy
Edit
MessageBubbleView(message: Message(text: "Hello", sender: .user))
Or embed in a chat view:

swift
Copy
Edit
ChatView(messages: $messages, onSend: { text in
    messages.append(Message(text: text, sender: .user))
})

📸 Preview
<img width="1206" height="2622" alt="ChatLightUI" src="https://github.com/user-attachments/assets/dff2cef3-3a6f-492c-aa54-12bb1cc3ee93" />
<img width="1206" height="2622" alt="ChatDarkUI" src="https://github.com/user-attachments/assets/c1e3e663-37c0-46cd-bff0-28cd539aecc6" />

