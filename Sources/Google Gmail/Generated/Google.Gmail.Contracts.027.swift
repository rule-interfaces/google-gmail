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

extension GoogleGmailContracts.API.Users.Settings.Cse {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Identities: Identities.Interface, Sendable {
        public protocol Interface {
            func list(userId: String, _ query: GoogleGmailContracts.API.Users.Settings.Cse.Identities.Request.ListQuery) async throws(Google.Gmail.Failure) -> Google.Gmail.ListCseIdentitiesResponse
            func create(
                userId: String,
                _ query: GoogleGmailContracts.API.Users.Settings.Cse.Identities.Request.CreateQuery,
                _ request: GoogleGmailContracts.API.Users.Settings.Cse.Identities.Request.Create
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.CseIdentity
            func get(
                userId: String,
                cseEmailAddress: String,
                _ query: GoogleGmailContracts.API.Users.Settings.Cse.Identities.Request.GetQuery
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.CseIdentity
            func update(
                userId: String,
                cseEmailAddress: String,
                _ request: GoogleGmailContracts.API.Users.Settings.Cse.Identities.Request.Update
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.CseIdentity
            func delete(userId: String, cseEmailAddress: String) async throws(Google.Gmail.Failure)
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Identities: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Settings.Cse.Identities.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "settings/cse/identities"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Settings.Cse.Identities.Request.ListQuery.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Identities.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "settings/cse/identities"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Settings.Cse.Identities.Request.CreateQuery.self)
        HTTP.Body.json(GoogleGmailContracts.API.Users.Settings.Cse.Identities.Request.Create.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Identities.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "settings/cse/identities"
        \.cseEmailAddress
        HTTP.Query.form(GoogleGmailContracts.API.Users.Settings.Cse.Identities.Request.GetQuery.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Identities.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "gmail/v1/users"
        \.userId
        "settings/cse/identities"
        \.cseEmailAddress
        HTTP.Body.json(GoogleGmailContracts.API.Users.Settings.Cse.Identities.Request.Update.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Identities.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "gmail/v1/users"
        \.userId
        "settings/cse/identities"
        \.cseEmailAddress
    }
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Identities {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Identities.Request {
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

extension GoogleGmailContracts.API.Users.Settings.Cse.Identities.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Identities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("emailAddress")
        public var emailAddress: String?
        @Named("primaryKeyPairId")
        public var primaryKeyPairId: String?
        @Named("signAndEncryptKeyPairs")
        public var signAndEncryptKeyPairs: Google.Gmail.SignAndEncryptKeyPairs?

        public init(emailAddress: String? = nil, primaryKeyPairId: String? = nil, signAndEncryptKeyPairs: Google.Gmail.SignAndEncryptKeyPairs? = nil) {
            self.emailAddress = emailAddress
            self.primaryKeyPairId = primaryKeyPairId
            self.signAndEncryptKeyPairs = signAndEncryptKeyPairs
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Identities.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Cse.Identities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("emailAddress")
        public var emailAddress: String?
        @Named("primaryKeyPairId")
        public var primaryKeyPairId: String?
        @Named("signAndEncryptKeyPairs")
        public var signAndEncryptKeyPairs: Google.Gmail.SignAndEncryptKeyPairs?

        public init(emailAddress: String? = nil, primaryKeyPairId: String? = nil, signAndEncryptKeyPairs: Google.Gmail.SignAndEncryptKeyPairs? = nil) {
            self.emailAddress = emailAddress
            self.primaryKeyPairId = primaryKeyPairId
            self.signAndEncryptKeyPairs = signAndEncryptKeyPairs
        }
    }
}
