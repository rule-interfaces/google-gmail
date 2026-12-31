import Coder_Macros
public import Form
public import Form_Macros
public import Google_Gmail_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleGmailContracts.API.Users.Drafts.Send {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resumable: Resumable.Interface, Sendable {
        public protocol Interface {
            func create(
                userId: String,
                _ query: GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Request.CreateQuery,
                _ headers: GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Request.CreateHeaders,
                _ request: GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Request.Create
            ) async throws(Google.Gmail.Failure) -> HTTP.Reply.Message<GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Reply.CreateHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Send.Resumable: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "resumable/upload/gmail/v1/users"
        \.userId
        "drafts/send"
        HTTP.Query.Pair("uploadType", "resumable")
        HTTP.Query.form(GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Request.CreateQuery.self)
        HTTP.Header.record(GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Request.CreateHeaders.self)
        HTTP.Body.json(GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Reply.CreateHeaders>, HTTP.Reply.Nothing>,
            Google.Gmail.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Reply.CreateHeaders.self), HTTP.Reply.Nothing()), or: Google.Gmail.Failure.refusal)
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Send.Resumable {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xUploadContentType: String?
        public var xUploadContentLength: Int64?

        public init(xUploadContentType: String? = nil, xUploadContentLength: Int64? = nil) {
            self.xUploadContentType = xUploadContentType
            self.xUploadContentLength = xUploadContentLength
        }
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var message: Google.Gmail.Message?

        public init(id: String? = nil, message: Google.Gmail.Message? = nil) {
            self.id = id
            self.message = message
        }
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Send.Resumable {
    public enum Reply {}
}

extension GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var location: String

        public init(location: String) {
            self.location = location
        }
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Request.CreateHeaders {
    public static var names: [String] { ["X-Upload-Content-Type", "X-Upload-Content-Length"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xUploadContentType: values.xUploadContentType, xUploadContentLength: values.xUploadContentLength)
    }

    public var values: Values { .init(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Upload-Content-Type")
        public var xUploadContentType: String?
        @Named("X-Upload-Content-Length")
        public var xUploadContentLength: Int64?

        public init(xUploadContentType: String? = nil, xUploadContentLength: Int64? = nil) {
            self.xUploadContentType = xUploadContentType
            self.xUploadContentLength = xUploadContentLength
        }
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String

        public init(location: String) {
            self.location = location
        }
    }
}
