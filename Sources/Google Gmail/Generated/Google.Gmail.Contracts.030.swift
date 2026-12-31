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
    public struct Delegates: Delegates.Interface, Sendable {
        public protocol Interface {
            func list(userId: String, _ query: GoogleGmailContracts.API.Users.Settings.Delegates.Request.ListQuery) async throws(Google.Gmail.Failure) -> Google.Gmail.ListDelegatesResponse
            func create(
                userId: String,
                _ query: GoogleGmailContracts.API.Users.Settings.Delegates.Request.CreateQuery,
                _ request: GoogleGmailContracts.API.Users.Settings.Delegates.Request.Create
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.Delegate
            func get(userId: String, delegateEmail: String, _ query: GoogleGmailContracts.API.Users.Settings.Delegates.Request.GetQuery) async throws(Google.Gmail.Failure) -> Google.Gmail.Delegate
            func delete(userId: String, delegateEmail: String) async throws(Google.Gmail.Failure)
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Delegates: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Settings.Delegates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "settings/delegates"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Settings.Delegates.Request.ListQuery.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.Delegates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "settings/delegates"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Settings.Delegates.Request.CreateQuery.self)
        HTTP.Body.json(GoogleGmailContracts.API.Users.Settings.Delegates.Request.Create.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.Delegates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "settings/delegates"
        \.delegateEmail
        HTTP.Query.form(GoogleGmailContracts.API.Users.Settings.Delegates.Request.GetQuery.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.Delegates.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "gmail/v1/users"
        \.userId
        "settings/delegates"
        \.delegateEmail
    }
}

extension GoogleGmailContracts.API.Users.Settings.Delegates {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Settings.Delegates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Delegates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Delegates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("delegateEmail")
        public var delegateEmail: String?
        @Named("verificationStatus")
        public var verificationStatus: GoogleGmailContracts.API.Users.Settings.Delegates.Request.Create.VerificationStatus?

        public init(delegateEmail: String? = nil, verificationStatus: GoogleGmailContracts.API.Users.Settings.Delegates.Request.Create.VerificationStatus? = nil) {
            self.delegateEmail = delegateEmail
            self.verificationStatus = verificationStatus
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Delegates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Delegates.Request.Create.VerificationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "verificationStatusUnspecified": .verificationStatusUnspecified
            case "accepted": .accepted
            case "pending": .pending
            case "rejected": .rejected
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .verificationStatusUnspecified: "verificationStatusUnspecified"
        case .accepted: "accepted"
        case .pending: "pending"
        case .rejected: "rejected"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Delegates.Request.Create {
    public enum VerificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verificationStatusUnspecified
        case accepted
        case pending
        case rejected
        case expired
        case other(String)
    }
}
