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
    public struct Imap: Imap.Interface, Sendable {
        public protocol Interface {
            func get(userId: String, _ query: GoogleGmailContracts.API.Users.Settings.Imap.Request.GetQuery) async throws(Google.Gmail.Failure) -> Google.Gmail.ImapSettings
            func replace(
                userId: String,
                _ query: GoogleGmailContracts.API.Users.Settings.Imap.Request.ReplaceQuery,
                _ request: GoogleGmailContracts.API.Users.Settings.Imap.Request.Replace
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.ImapSettings
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Imap: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Settings.Imap.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "settings/imap"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Settings.Imap.Request.GetQuery.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.Imap.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "gmail/v1/users"
        \.userId
        "settings/imap"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Settings.Imap.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleGmailContracts.API.Users.Settings.Imap.Request.Replace.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.Imap {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Settings.Imap.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Imap.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Imap.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("autoExpunge")
        public var autoExpunge: Bool?
        public var enabled: Bool?
        @Named("expungeBehavior")
        public var expungeBehavior: GoogleGmailContracts.API.Users.Settings.Imap.Request.Replace.ExpungeBehavior?
        @Named("maxFolderSize")
        public var maxFolderSize: Int32?

        public init(autoExpunge: Bool? = nil, enabled: Bool? = nil, expungeBehavior: GoogleGmailContracts.API.Users.Settings.Imap.Request.Replace.ExpungeBehavior? = nil, maxFolderSize: Int32? = nil) {
            self.autoExpunge = autoExpunge
            self.enabled = enabled
            self.expungeBehavior = expungeBehavior
            self.maxFolderSize = maxFolderSize
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Imap.Request.Replace.ExpungeBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "expungeBehaviorUnspecified": .expungeBehaviorUnspecified
            case "archive": .archive
            case "trash": .trash
            case "deleteForever": .deleteForever
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .expungeBehaviorUnspecified: "expungeBehaviorUnspecified"
        case .archive: "archive"
        case .trash: "trash"
        case .deleteForever: "deleteForever"
        case .other(let value): value
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Imap.Request.Replace {
    public enum ExpungeBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case expungeBehaviorUnspecified
        case archive
        case trash
        case deleteForever
        case other(String)
    }
}
