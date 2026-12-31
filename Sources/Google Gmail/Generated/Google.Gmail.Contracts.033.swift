public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4648
public import Form_Macros
public import Google_Gmail_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_4648
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension GoogleGmailContracts.API.Users.Settings.SendAs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SmimeInfo: SmimeInfo.Interface, Sendable {
        public protocol Interface {
            func get(
                userId: String,
                sendAsEmail: String,
                id: String,
                _ query: GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.Request.GetQuery
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.SmimeInfo
            func delete(userId: String, sendAsEmail: String, id: String) async throws(Google.Gmail.Failure)
            func list(
                userId: String,
                sendAsEmail: String,
                _ query: GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.Request.ListQuery
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.ListSmimeInfoResponse
            func create(
                userId: String,
                sendAsEmail: String,
                _ query: GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.Request.CreateQuery,
                _ request: GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.Request.Create
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.SmimeInfo
            func setDefault(userId: String, sendAsEmail: String, id: String) async throws(Google.Gmail.Failure)
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "settings/sendAs"
        \.sendAsEmail
        "smimeInfo"
        \.id
        HTTP.Query.form(GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.Request.GetQuery.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "gmail/v1/users"
        \.userId
        "settings/sendAs"
        \.sendAsEmail
        "smimeInfo"
        \.id
    }
}

extension GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "settings/sendAs"
        \.sendAsEmail
        "smimeInfo"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.Request.ListQuery.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "settings/sendAs"
        \.sendAsEmail
        "smimeInfo"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.Request.CreateQuery.self)
        HTTP.Body.json(GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.Request.Create.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.SetDefault: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "settings/sendAs"
        \.sendAsEmail
        "smimeInfo"
        \.id
        "setDefault"
    }
}

extension GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("encryptedKeyPassword")
        public var encryptedKeyPassword: String?
        public var expiration: Coder::Coder.Text<Int64>?
        public var id: String?
        @Named("isDefault")
        public var isDefault: Bool?
        @Named("issuerCn")
        public var issuerCn: String?
        public var pem: String?
        public var pkcs12: IETF.RFC.`4648`.Base64.Bytes?

        public init(
            encryptedKeyPassword: String? = nil,
            expiration: Coder::Coder.Text<Int64>? = nil,
            id: String? = nil,
            isDefault: Bool? = nil,
            issuerCn: String? = nil,
            pem: String? = nil,
            pkcs12: IETF.RFC.`4648`.Base64.Bytes? = nil
        ) {
            self.encryptedKeyPassword = encryptedKeyPassword
            self.expiration = expiration
            self.id = id
            self.isDefault = isDefault
            self.issuerCn = issuerCn
            self.pem = pem
            self.pkcs12 = pkcs12
        }
    }
}
