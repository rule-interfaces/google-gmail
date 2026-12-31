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

extension GoogleGmailContracts.API.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Drafts: Drafts.Interface, Sendable {
        public protocol Interface {
            var upload: GoogleGmailContracts.API.Users.Drafts.Upload { get }
            var send: GoogleGmailContracts.API.Users.Drafts.Send { get }
            var resumable: GoogleGmailContracts.API.Users.Drafts.Resumable { get }
            func list(userId: String, _ query: GoogleGmailContracts.API.Users.Drafts.Request.ListQuery) async throws(Google.Gmail.Failure) -> Google.Gmail.ListDraftsResponse
            func create(
                userId: String,
                _ query: GoogleGmailContracts.API.Users.Drafts.Request.CreateQuery,
                _ request: GoogleGmailContracts.API.Users.Drafts.Request.Create
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.Draft
            func get(userId: String, id: String, _ query: GoogleGmailContracts.API.Users.Drafts.Request.GetQuery) async throws(Google.Gmail.Failure) -> Google.Gmail.Draft
            func replace(
                userId: String,
                id: String,
                _ query: GoogleGmailContracts.API.Users.Drafts.Request.ReplaceQuery,
                _ request: GoogleGmailContracts.API.Users.Drafts.Request.Replace
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.Draft
            func delete(userId: String, id: String) async throws(Google.Gmail.Failure)
        }
    }
}

extension GoogleGmailContracts.API.Users.Drafts: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Drafts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "drafts"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Drafts.Request.ListQuery.self)
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "drafts"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Drafts.Request.CreateQuery.self)
        HTTP.Body.json(GoogleGmailContracts.API.Users.Drafts.Request.Create.self)
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "drafts"
        \.id
        HTTP.Query.form(GoogleGmailContracts.API.Users.Drafts.Request.GetQuery.self)
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "gmail/v1/users"
        \.userId
        "drafts"
        \.id
        HTTP.Query.form(GoogleGmailContracts.API.Users.Drafts.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleGmailContracts.API.Users.Drafts.Request.Replace.self)
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "gmail/v1/users"
        \.userId
        "drafts"
        \.id
    }
}

extension GoogleGmailContracts.API.Users.Drafts {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Drafts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("includeSpamTrash")
        public var includeSpamTrash: Bool?
        @Named("maxResults")
        public var maxResults: UInt32?
        @Named("pageToken")
        public var pageToken: String?
        public var q: String?
        public var fields: String?

        public init(includeSpamTrash: Bool? = nil, maxResults: UInt32? = nil, pageToken: String? = nil, q: String? = nil, fields: String? = nil) {
            self.includeSpamTrash = includeSpamTrash
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.q = q
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Request {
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

extension GoogleGmailContracts.API.Users.Drafts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var format: GoogleGmailContracts.API.Users.Drafts.Request.GetQuery.Format?
        public var fields: String?

        public init(format: GoogleGmailContracts.API.Users.Drafts.Request.GetQuery.Format? = nil, fields: String? = nil) {
            self.format = format
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var message: Google.Gmail.Message?

        public init(id: String? = nil, message: Google.Gmail.Message? = nil) {
            self.id = id
            self.message = message
        }
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension GoogleGmailContracts.API.Users.Drafts.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case minimal
        case full
        case raw
        case metadata
    }
}
