public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_Gmail_Types
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleGmailContracts.API.Users.Settings.Cse {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keypairs: Keypairs.Interface, Sendable {
        public protocol Interface {
            func disable(
                userId: String,
                keyPairId: String,
                _ query: GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.DisableQuery,
                _ request: JSON
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.CseKeyPair
            func enable(
                userId: String,
                keyPairId: String,
                _ query: GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.EnableQuery,
                _ request: JSON
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.CseKeyPair
            func obliterate(userId: String, keyPairId: String, _ request: JSON) async throws(Google.Gmail.Failure)
            func list(userId: String, _ query: GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.ListQuery) async throws(Google.Gmail.Failure) -> Google.Gmail.ListCseKeyPairsResponse
            func create(
                userId: String,
                _ query: GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.CreateQuery,
                _ request: GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.Create
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.CseKeyPair
            func get(userId: String, keyPairId: String, _ query: GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.GetQuery) async throws(Google.Gmail.Failure) -> Google.Gmail.CseKeyPair
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Keypairs: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "settings/cse/keypairs"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.ListQuery.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "settings/cse/keypairs"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.CreateQuery.self)
        HTTP.Body.json(GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.Create.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Disable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "settings/cse/keypairs"
        HTTP.Segment.Value<String>(ending: ":disable")
        HTTP.Query.form(GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.DisableQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Enable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "settings/cse/keypairs"
        HTTP.Segment.Value<String>(ending: ":enable")
        HTTP.Query.form(GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.EnableQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "settings/cse/keypairs"
        \.keyPairId
        HTTP.Query.form(GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.GetQuery.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Obliterate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "settings/cse/keypairs"
        HTTP.Segment.Value<String>(ending: ":obliterate")
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Keypairs {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("chainValidation")
        public var chainValidation: GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.CreateQuery.ChainValidation?
        public var fields: String?

        public init(chainValidation: GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.CreateQuery.ChainValidation? = nil, fields: String? = nil) {
            self.chainValidation = chainValidation
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("disableTime")
        public var disableTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("enablementState")
        public var enablementState: GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.Create.EnablementState?
        @Named("keyPairId")
        public var keyPairId: String?
        public var pem: String?
        public var pkcs7: String?
        @Named("privateKeyMetadata")
        public var privateKeyMetadata: [Google.Gmail.CsePrivateKeyMetadata]?
        @Named("subjectEmailAddresses")
        public var subjectEmailAddresses: [String]?

        public init(
            disableTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            enablementState: GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.Create.EnablementState? = nil,
            keyPairId: String? = nil,
            pem: String? = nil,
            pkcs7: String? = nil,
            privateKeyMetadata: [Google.Gmail.CsePrivateKeyMetadata]? = nil,
            subjectEmailAddresses: [String]? = nil
        ) {
            self.disableTime = disableTime
            self.enablementState = enablementState
            self.keyPairId = keyPairId
            self.pem = pem
            self.pkcs7 = pkcs7
            self.privateKeyMetadata = privateKeyMetadata
            self.subjectEmailAddresses = subjectEmailAddresses
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DisableQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct EnableQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.CreateQuery.ChainValidation {
    public var description: String { rawValue }
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.CreateQuery {
    public enum ChainValidation: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case none
    }
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.Create.EnablementState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "stateUnspecified": .stateUnspecified
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "stateUnspecified"
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.Create {
    public enum EnablementState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case enabled
        case disabled
        case other(String)
    }
}
