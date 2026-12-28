import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PopSettings: Hashable, Sendable, JSON.Coded {
        @Named("accessWindow")
        public var accessWindow: Google.Gmail.PopSettings.AccessWindow?
        public var disposition: Google.Gmail.PopSettings.Disposition?

        public init(accessWindow: Google.Gmail.PopSettings.AccessWindow? = nil, disposition: Google.Gmail.PopSettings.Disposition? = nil) {
            self.accessWindow = accessWindow
            self.disposition = disposition
        }
    }
}

extension Google.Gmail.PopSettings.AccessWindow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accessWindowUnspecified": .accessWindowUnspecified
            case "disabled": .disabled
            case "fromNowOn": .fromNowOn
            case "allMail": .allMail
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessWindowUnspecified: "accessWindowUnspecified"
        case .disabled: "disabled"
        case .fromNowOn: "fromNowOn"
        case .allMail: "allMail"
        case .other(let value): value
        }
    }
}

extension Google.Gmail.PopSettings.Disposition {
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

extension Google.Gmail.PopSettings {
    public enum AccessWindow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessWindowUnspecified
        case disabled
        case fromNowOn
        case allMail
        case other(String)
    }
}

extension Google.Gmail.PopSettings {
    public enum Disposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dispositionUnspecified
        case leaveInInbox
        case archive
        case trash
        case markRead
        case other(String)
    }
}
