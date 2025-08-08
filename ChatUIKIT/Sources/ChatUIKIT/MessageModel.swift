// The Swift Programming Language
// https://docs.swift.org/swift-book
// MessageModel.swift

import Foundation
import SwiftUI

public struct Message: Identifiable, Equatable {
    public let id: UUID
    public let text: String
    public let sender: Sender
    public let timestamp: Date
    
    public init(id: UUID = UUID(), text: String, sender: Sender, timestamp: Date = Date()) {
        self.id = id
        self.text = text
        self.sender = sender
        self.timestamp = timestamp
    }
    
    public enum Sender {
        case user
        case other
    }
}
