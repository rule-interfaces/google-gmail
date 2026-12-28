import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoForwarding: Hashable, Sendable, JSON.Coded {
        public var disposition: Google.Gmail.AutoForwarding.Disposition?
        @Named("emailAddress")
        public var emailAddress: String?
        public var enabled: Bool?

        public init(disposition: Google.Gmail.AutoForwarding.Disposition? = nil, emailAddress: String? = nil, enabled: Bool? = nil) {
            self.disposition = disposition
            self.emailAddress = emailAddress
            self.enabled = enabled
        }
    }
}

extension Google.Gmail.AutoForwarding.Disposition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dispositionUnspecified": .dispositionUnspecified
            case "leaveInInbox": .leaveInInbox
            case "archive": .archive
            case "trash": .trash
            case "markRead": .markRead
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dispositionUnspecified: "dispositionUnspecified"
        case .leaveInInbox: "leaveInInbox"
        case .archive: "archive"
        case .trash: "trash"
        case .markRead: "markRead"
        case .other(let value): value
        }
    }
}

extension Google.Gmail.AutoForwarding {
    public enum Disposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dispositionUnspecified
        case leaveInInbox
        case archive
        case trash
        case markRead
        case other(String)
    }
}
