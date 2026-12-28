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
    public struct ForwardingAddresses: ForwardingAddresses.Interface, Sendable {
        public protocol Interface {
            func list(userId: String) async throws(Google.Gmail.Failure) -> Google.Gmail.ListForwardingAddressesResponse
            func create(userId: String, _ request: GoogleGmailContracts.API.Users.Settings.ForwardingAddresses.Request.Create) async throws(Google.Gmail.Failure) -> Google.Gmail.ForwardingAddress
            func get(userId: String, forwardingEmail: String) async throws(Google.Gmail.Failure) -> Google.Gmail.ForwardingAddress
            func delete(userId: String, forwardingEmail: String) async throws(Google.Gmail.Failure)
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.ForwardingAddresses: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Settings.ForwardingAddresses.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "settings/forwardingAddresses"
    }
}

extension GoogleGmailContracts.API.Users.Settings.ForwardingAddresses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "settings/forwardingAddresses"
        HTTP.Body.json(GoogleGmailContracts.API.Users.Settings.ForwardingAddresses.Request.Create.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.ForwardingAddresses.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "settings/forwardingAddresses"
        \.forwardingEmail
    }
}

extension GoogleGmailContracts.API.Users.Settings.ForwardingAddresses.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "gmail/v1/users"
        \.userId
        "settings/forwardingAddresses"
        \.forwardingEmail
    }
}

extension GoogleGmailContracts.API.Users.Settings.ForwardingAddresses {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Settings.ForwardingAddresses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("forwardingEmail")
        public var forwardingEmail: String?
        @Named("verificationStatus")
        public var verificationStatus: GoogleGmailContracts.API.Users.Settings.ForwardingAddresses.Request.Create.VerificationStatus?

        public init(forwardingEmail: String? = nil, verificationStatus: GoogleGmailContracts.API.Users.Settings.ForwardingAddresses.Request.Create.VerificationStatus? = nil) {
            self.forwardingEmail = forwardingEmail
            self.verificationStatus = verificationStatus
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.ForwardingAddresses.Request.Create.VerificationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "verificationStatusUnspecified": .verificationStatusUnspecified
            case "accepted": .accepted
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .verificationStatusUnspecified: "verificationStatusUnspecified"
        case .accepted: "accepted"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.ForwardingAddresses.Request.Create {
    public enum VerificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verificationStatusUnspecified
        case accepted
        case pending
        case other(String)
    }
}
