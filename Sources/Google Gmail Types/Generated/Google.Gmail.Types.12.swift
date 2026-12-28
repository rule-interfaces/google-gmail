import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Label: Hashable, Sendable, JSON.Coded {
        public var color: Google.Gmail.LabelColor?
        public var id: String?
        @Named("labelListVisibility")
        public var labelListVisibility: Google.Gmail.Label.LabelListVisibility?
        @Named("messageListVisibility")
        public var messageListVisibility: Google.Gmail.Label.MessageListVisibility?
        @Named("messagesTotal")
        public var messagesTotal: Int32?
        @Named("messagesUnread")
        public var messagesUnread: Int32?
        public var name: String?
        @Named("threadsTotal")
        public var threadsTotal: Int32?
        @Named("threadsUnread")
        public var threadsUnread: Int32?
        public var type: Google.Gmail.Label.TypeValue?

        public init(
            color: Google.Gmail.LabelColor? = nil,
            id: String? = nil,
            labelListVisibility: Google.Gmail.Label.LabelListVisibility? = nil,
            messageListVisibility: Google.Gmail.Label.MessageListVisibility? = nil,
            messagesTotal: Int32? = nil,
            messagesUnread: Int32? = nil,
            name: String? = nil,
            threadsTotal: Int32? = nil,
            threadsUnread: Int32? = nil,
            type: Google.Gmail.Label.TypeValue? = nil
        ) {
            self.color = color
            self.id = id
            self.labelListVisibility = labelListVisibility
            self.messageListVisibility = messageListVisibility
            self.messagesTotal = messagesTotal
            self.messagesUnread = messagesUnread
            self.name = name
            self.threadsTotal = threadsTotal
            self.threadsUnread = threadsUnread
            self.type = type
        }
    }
}

extension Google.Gmail.Label.LabelListVisibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "labelShow": .labelShow
            case "labelShowIfUnread": .labelShowIfUnread
            case "labelHide": .labelHide
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .labelShow: "labelShow"
        case .labelShowIfUnread: "labelShowIfUnread"
        case .labelHide: "labelHide"
        case .other(let value): value
        }
    }
}

extension Google.Gmail.Label.MessageListVisibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "show": .show
            case "hide": .hide
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .show: "show"
        case .hide: "hide"
        case .other(let value): value
        }
    }
}

extension Google.Gmail.Label.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Google.Gmail.Label {
    public enum LabelListVisibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case labelShow
        case labelShowIfUnread
        case labelHide
        case other(String)
    }
}

extension Google.Gmail.Label {
    public enum MessageListVisibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case show
        case hide
        case other(String)
    }
}

extension Google.Gmail.Label {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case user
        case other(String)
    }
}
