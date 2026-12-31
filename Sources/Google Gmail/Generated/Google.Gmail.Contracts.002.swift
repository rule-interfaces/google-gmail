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

extension GoogleGmailContracts.API.Users.Drafts.Send {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func multipart(
                userId: String,
                _ query: GoogleGmailContracts.API.Users.Drafts.Send.Upload.Request.MultipartQuery,
                _ request: HTTP.Body.Multipart.Related<Google.Gmail.Draft>
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.Message
            func create(
                userId: String,
                _ query: GoogleGmailContracts.API.Users.Drafts.Send.Upload.Request.CreateQuery,
                _ request: HTTP.Body.Media
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.Message
        }
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Send.Upload: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Drafts.Send.Upload.Multipart: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/gmail/v1/users"
        \.userId
        "drafts/send"
        HTTP.Query.Pair("uploadType", "multipart")
        HTTP.Query.form(GoogleGmailContracts.API.Users.Drafts.Send.Upload.Request.MultipartQuery.self)
        HTTP.Body.related(HTTP.Body.JSON(Google.Gmail.Draft.coder))
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Send.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/gmail/v1/users"
        \.userId
        "drafts/send"
        HTTP.Query.Pair("uploadType", "media")
        HTTP.Query.form(GoogleGmailContracts.API.Users.Drafts.Send.Upload.Request.CreateQuery.self)
        HTTP.Body.Media.Coder()
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Send.Upload {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Drafts.Send.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MultipartQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Send.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
