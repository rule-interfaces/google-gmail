import Coder_Macros
public import Google_Gmail_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleGmailContracts.API.Users.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pop: Pop.Interface, Sendable {
        public protocol Interface {
            func get(userId: String) async throws(Google.Gmail.Failure) -> Google.Gmail.PopSettings
            func replace(userId: String, _ request: GoogleGmailContracts.API.Users.Settings.Pop.Request.Replace) async throws(Google.Gmail.Failure) -> Google.Gmail.PopSettings
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Pop: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Settings.Pop.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "settings/pop"
    }
}

extension GoogleGmailContracts.API.Users.Settings.Pop.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "gmail/v1/users"
        \.userId
        "settings/pop"
        HTTP.Body.json(GoogleGmailContracts.API.Users.Settings.Pop.Request.Replace.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.Pop {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Settings.Pop.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("accessWindow")
        public var accessWindow: GoogleGmailContracts.API.Users.Settings.Pop.Request.Replace.AccessWindow?
        public var disposition: GoogleGmailContracts.API.Users.Settings.Pop.Request.Replace.Disposition?

        public init(
            accessWindow: GoogleGmailContracts.API.Users.Settings.Pop.Request.Replace.AccessWindow? = nil,
            disposition: GoogleGmailContracts.API.Users.Settings.Pop.Request.Replace.Disposition? = nil
        ) {
            self.accessWindow = accessWindow
            self.disposition = disposition
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Pop.Request.Replace.AccessWindow {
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

extension GoogleGmailContracts.API.Users.Settings.Pop.Request.Replace.Disposition {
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

extension GoogleGmailContracts.API.Users.Settings.Pop.Request.Replace {
    public enum AccessWindow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessWindowUnspecified
        case disabled
        case fromNowOn
        case allMail
        case other(String)
    }
}

extension GoogleGmailContracts.API.Users.Settings.Pop.Request.Replace {
    public enum Disposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dispositionUnspecified
        case leaveInInbox
        case archive
        case trash
        case markRead
        case other(String)
    }
}
