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
    public struct SendAs: SendAs.Interface, Sendable {
        public protocol Interface {
            var smimeInfo: GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo { get }
            func list(userId: String) async throws(Google.Gmail.Failure) -> Google.Gmail.ListSendAsResponse
            func create(userId: String, _ request: GoogleGmailContracts.API.Users.Settings.SendAs.Request.Create) async throws(Google.Gmail.Failure) -> Google.Gmail.SendAs
            func get(userId: String, sendAsEmail: String) async throws(Google.Gmail.Failure) -> Google.Gmail.SendAs
            func replace(userId: String, sendAsEmail: String, _ request: GoogleGmailContracts.API.Users.Settings.SendAs.Request.Replace) async throws(Google.Gmail.Failure) -> Google.Gmail.SendAs
            func update(userId: String, sendAsEmail: String, _ request: GoogleGmailContracts.API.Users.Settings.SendAs.Request.Update) async throws(Google.Gmail.Failure) -> Google.Gmail.SendAs
            func delete(userId: String, sendAsEmail: String) async throws(Google.Gmail.Failure)
            func verify(userId: String, sendAsEmail: String) async throws(Google.Gmail.Failure)
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.SendAs: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Settings.SendAs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "settings/sendAs"
    }
}

extension GoogleGmailContracts.API.Users.Settings.SendAs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "settings/sendAs"
        HTTP.Body.json(GoogleGmailContracts.API.Users.Settings.SendAs.Request.Create.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.SendAs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "settings/sendAs"
        \.sendAsEmail
    }
}

extension GoogleGmailContracts.API.Users.Settings.SendAs.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "gmail/v1/users"
        \.userId
        "settings/sendAs"
        \.sendAsEmail
        HTTP.Body.json(GoogleGmailContracts.API.Users.Settings.SendAs.Request.Replace.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.SendAs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "gmail/v1/users"
        \.userId
        "settings/sendAs"
        \.sendAsEmail
        HTTP.Body.json(GoogleGmailContracts.API.Users.Settings.SendAs.Request.Update.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.SendAs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "gmail/v1/users"
        \.userId
        "settings/sendAs"
        \.sendAsEmail
    }
}

extension GoogleGmailContracts.API.Users.Settings.SendAs.Verify: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "settings/sendAs"
        \.sendAsEmail
        "verify"
    }
}

extension GoogleGmailContracts.API.Users.Settings.SendAs {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Settings.SendAs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        @Named("isDefault")
        public var isDefault: Bool?
        @Named("isPrimary")
        public var isPrimary: Bool?
        @Named("replyToAddress")
        public var replyToAddress: String?
        @Named("sendAsEmail")
        public var sendAsEmail: String?
        public var signature: String?
        @Named("smtpMsa")
        public var smtpMsa: Google.Gmail.SmtpMsa?
        @Named("treatAsAlias")
        public var treatAsAlias: Bool?
        @Named("verificationStatus")
        public var verificationStatus: GoogleGmailContracts.API.Users.Settings.SendAs.Request.Create.VerificationStatus?

        public init(
            displayName: String? = nil,
            isDefault: Bool? = nil,
            isPrimary: Bool? = nil,
            replyToAddress: String? = nil,
            sendAsEmail: String? = nil,
            signature: String? = nil,
            smtpMsa: Google.Gmail.SmtpMsa? = nil,
            treatAsAlias: Bool? = nil,
            verificationStatus: GoogleGmailContracts.API.Users.Settings.SendAs.Request.Create.VerificationStatus? = nil
        ) {
            self.displayName = displayName
            self.isDefault = isDefault
            self.isPrimary = isPrimary
            self.replyToAddress = replyToAddress
            self.sendAsEmail = sendAsEmail
            self.signature = signature
            self.smtpMsa = smtpMsa
            self.treatAsAlias = treatAsAlias
            self.verificationStatus = verificationStatus
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.SendAs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        @Named("isDefault")
        public var isDefault: Bool?
        @Named("isPrimary")
        public var isPrimary: Bool?
        @Named("replyToAddress")
        public var replyToAddress: String?
        @Named("sendAsEmail")
        public var sendAsEmail: String?
        public var signature: String?
        @Named("smtpMsa")
        public var smtpMsa: Google.Gmail.SmtpMsa?
        @Named("treatAsAlias")
        public var treatAsAlias: Bool?
        @Named("verificationStatus")
        public var verificationStatus: GoogleGmailContracts.API.Users.Settings.SendAs.Request.Replace.VerificationStatus?

        public init(
            displayName: String? = nil,
            isDefault: Bool? = nil,
            isPrimary: Bool? = nil,
            replyToAddress: String? = nil,
            sendAsEmail: String? = nil,
            signature: String? = nil,
            smtpMsa: Google.Gmail.SmtpMsa? = nil,
            treatAsAlias: Bool? = nil,
            verificationStatus: GoogleGmailContracts.API.Users.Settings.SendAs.Request.Replace.VerificationStatus? = nil
        ) {
            self.displayName = displayName
            self.isDefault = isDefault
            self.isPrimary = isPrimary
            self.replyToAddress = replyToAddress
            self.sendAsEmail = sendAsEmail
            self.signature = signature
            self.smtpMsa = smtpMsa
            self.treatAsAlias = treatAsAlias
            self.verificationStatus = verificationStatus
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.SendAs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        @Named("isDefault")
        public var isDefault: Bool?
        @Named("isPrimary")
        public var isPrimary: Bool?
        @Named("replyToAddress")
        public var replyToAddress: String?
        @Named("sendAsEmail")
        public var sendAsEmail: String?
        public var signature: String?
        @Named("smtpMsa")
        public var smtpMsa: Google.Gmail.SmtpMsa?
        @Named("treatAsAlias")
        public var treatAsAlias: Bool?
        @Named("verificationStatus")
        public var verificationStatus: GoogleGmailContracts.API.Users.Settings.SendAs.Request.Update.VerificationStatus?

        public init(
            displayName: String? = nil,
            isDefault: Bool? = nil,
            isPrimary: Bool? = nil,
            replyToAddress: String? = nil,
            sendAsEmail: String? = nil,
            signature: String? = nil,
            smtpMsa: Google.Gmail.SmtpMsa? = nil,
            treatAsAlias: Bool? = nil,
            verificationStatus: GoogleGmailContracts.API.Users.Settings.SendAs.Request.Update.VerificationStatus? = nil
        ) {
            self.displayName = displayName
            self.isDefault = isDefault
            self.isPrimary = isPrimary
            self.replyToAddress = replyToAddress
            self.sendAsEmail = sendAsEmail
            self.signature = signature
            self.smtpMsa = smtpMsa
            self.treatAsAlias = treatAsAlias
            self.verificationStatus = verificationStatus
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.SendAs.Request.Create.VerificationStatus {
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

extension GoogleGmailContracts.API.Users.Settings.SendAs.Request.Create {
    public enum VerificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verificationStatusUnspecified
        case accepted
        case pending
        case other(String)
    }
}

extension GoogleGmailContracts.API.Users.Settings.SendAs.Request.Replace.VerificationStatus {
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

extension GoogleGmailContracts.API.Users.Settings.SendAs.Request.Replace {
    public enum VerificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verificationStatusUnspecified
        case accepted
        case pending
        case other(String)
    }
}

extension GoogleGmailContracts.API.Users.Settings.SendAs.Request.Update.VerificationStatus {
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

extension GoogleGmailContracts.API.Users.Settings.SendAs.Request.Update {
    public enum VerificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verificationStatusUnspecified
        case accepted
        case pending
        case other(String)
    }
}
