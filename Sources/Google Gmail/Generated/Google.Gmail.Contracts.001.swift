public import Form
public import Form_Macros
public import Google_Gmail_Types
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleGmailContracts.API.Users.Drafts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func multipart(
                userId: String,
                _ query: GoogleGmailContracts.API.Users.Drafts.Upload.Request.MultipartUserIdQuery,
                _ request: HTTP.Body.Multipart.Related<Google.Gmail.Draft>
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.Draft
            func multipart(
                userId: String,
                id: String,
                _ query: GoogleGmailContracts.API.Users.Drafts.Upload.Request.MultipartUserIdIdQuery,
                _ request: HTTP.Body.Multipart.Related<Google.Gmail.Draft>
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.Draft
            func create(userId: String, _ query: GoogleGmailContracts.API.Users.Drafts.Upload.Request.CreateQuery, _ request: HTTP.Body.Media) async throws(Google.Gmail.Failure) -> Google.Gmail.Draft
            func replace(
                userId: String,
                id: String,
                _ query: GoogleGmailContracts.API.Users.Drafts.Upload.Request.ReplaceQuery,
                _ request: HTTP.Body.Media
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.Draft
        }
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Upload: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Drafts.Upload.MultipartUserIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/gmail/v1/users"
        \.userId
        "drafts"
        HTTP.Query.Pair("uploadType", "multipart")
        HTTP.Query.form(GoogleGmailContracts.API.Users.Drafts.Upload.Request.MultipartUserIdQuery.self)
        HTTP.Body.related(HTTP.Body.JSON(Google.Gmail.Draft.coder))
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Upload.MultipartUserIdId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "upload/gmail/v1/users"
        \.userId
        "drafts"
        \.id
        HTTP.Query.Pair("uploadType", "multipart")
        HTTP.Query.form(GoogleGmailContracts.API.Users.Drafts.Upload.Request.MultipartUserIdIdQuery.self)
        HTTP.Body.related(HTTP.Body.JSON(Google.Gmail.Draft.coder))
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/gmail/v1/users"
        \.userId
        "drafts"
        HTTP.Query.Pair("uploadType", "media")
        HTTP.Query.form(GoogleGmailContracts.API.Users.Drafts.Upload.Request.CreateQuery.self)
        HTTP.Body.Media.Coder()
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Upload.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "upload/gmail/v1/users"
        \.userId
        "drafts"
        \.id
        HTTP.Query.Pair("uploadType", "media")
        HTTP.Query.form(GoogleGmailContracts.API.Users.Drafts.Upload.Request.ReplaceQuery.self)
        HTTP.Body.Media.Coder()
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Upload {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Drafts.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MultipartUserIdQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MultipartUserIdIdQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
