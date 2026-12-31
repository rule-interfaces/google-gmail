import Coder_Macros
public import Form
public import Form_Macros
public import Google_Gmail_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleGmailContracts.API.Users.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AutoForwarding: AutoForwarding.Interface, Sendable {
        public protocol Interface {
            func get(userId: String, _ query: GoogleGmailContracts.API.Users.Settings.AutoForwarding.Request.GetQuery) async throws(Google.Gmail.Failure) -> Google.Gmail.AutoForwarding
            func replace(
                userId: String,
                _ query: GoogleGmailContracts.API.Users.Settings.AutoForwarding.Request.ReplaceQuery,
                _ request: GoogleGmailContracts.API.Users.Settings.AutoForwarding.Request.Replace
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.AutoForwarding
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.AutoForwarding: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Settings.AutoForwarding.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "settings/autoForwarding"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Settings.AutoForwarding.Request.GetQuery.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.AutoForwarding.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "gmail/v1/users"
        \.userId
        "settings/autoForwarding"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Settings.AutoForwarding.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleGmailContracts.API.Users.Settings.AutoForwarding.Request.Replace.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.AutoForwarding {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Settings.AutoForwarding.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.AutoForwarding.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.AutoForwarding.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var disposition: GoogleGmailContracts.API.Users.Settings.AutoForwarding.Request.Replace.Disposition?
        @Named("emailAddress")
        public var emailAddress: String?
        public var enabled: Bool?

        public init(disposition: GoogleGmailContracts.API.Users.Settings.AutoForwarding.Request.Replace.Disposition? = nil, emailAddress: String? = nil, enabled: Bool? = nil) {
            self.disposition = disposition
            self.emailAddress = emailAddress
            self.enabled = enabled
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.AutoForwarding.Request.Replace.Disposition {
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

extension GoogleGmailContracts.API.Users.Settings.AutoForwarding.Request.Replace {
    public enum Disposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dispositionUnspecified
        case leaveInInbox
        case archive
        case trash
        case markRead
        case other(String)
    }
}
