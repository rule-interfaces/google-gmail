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
    public struct Threads: Threads.Interface, Sendable {
        public protocol Interface {
            func get(userId: String, id: String, _ query: GoogleGmailContracts.API.Users.Threads.Request.GetQuery) async throws(Google.Gmail.Failure) -> Google.Gmail.Thread
            func delete(userId: String, id: String) async throws(Google.Gmail.Failure)
            func list(userId: String, _ query: GoogleGmailContracts.API.Users.Threads.Request.ListQuery) async throws(Google.Gmail.Failure) -> Google.Gmail.ListThreadsResponse
            func modify(
                userId: String,
                id: String,
                _ query: GoogleGmailContracts.API.Users.Threads.Request.ModifyQuery,
                _ request: GoogleGmailContracts.API.Users.Threads.Request.Modify
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.Thread
            func trash(userId: String, id: String, _ query: GoogleGmailContracts.API.Users.Threads.Request.TrashQuery) async throws(Google.Gmail.Failure) -> Google.Gmail.Thread
            func untrash(userId: String, id: String, _ query: GoogleGmailContracts.API.Users.Threads.Request.UntrashQuery) async throws(Google.Gmail.Failure) -> Google.Gmail.Thread
        }
    }
}

extension GoogleGmailContracts.API.Users.Threads: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Threads.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "threads"
        \.id
        HTTP.Query.form(GoogleGmailContracts.API.Users.Threads.Request.GetQuery.self)
    }
}

extension GoogleGmailContracts.API.Users.Threads.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "gmail/v1/users"
        \.userId
        "threads"
        \.id
    }
}

extension GoogleGmailContracts.API.Users.Threads.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "threads"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Threads.Request.ListQuery.self)
    }
}

extension GoogleGmailContracts.API.Users.Threads.Modify: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "threads"
        \.id
        "modify"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Threads.Request.ModifyQuery.self)
        HTTP.Body.json(GoogleGmailContracts.API.Users.Threads.Request.Modify.self)
    }
}

extension GoogleGmailContracts.API.Users.Threads.Trash: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "threads"
        \.id
        "trash"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Threads.Request.TrashQuery.self)
    }
}

extension GoogleGmailContracts.API.Users.Threads.Untrash: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "threads"
        \.id
        "untrash"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Threads.Request.UntrashQuery.self)
    }
}

extension GoogleGmailContracts.API.Users.Threads {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Threads.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var format: GoogleGmailContracts.API.Users.Threads.Request.GetQuery.Format?
        @Named("metadataHeaders")
        public var metadataHeaders: [String]?
        public var fields: String?

        public init(format: GoogleGmailContracts.API.Users.Threads.Request.GetQuery.Format? = nil, metadataHeaders: [String]? = nil, fields: String? = nil) {
            self.format = format
            self.metadataHeaders = metadataHeaders
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Threads.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("includeSpamTrash")
        public var includeSpamTrash: Bool?
        @Named("labelIds")
        public var labelIds: [String]?
        @Named("maxResults")
        public var maxResults: UInt32?
        @Named("pageToken")
        public var pageToken: String?
        public var q: String?
        public var fields: String?

        public init(includeSpamTrash: Bool? = nil, labelIds: [String]? = nil, maxResults: UInt32? = nil, pageToken: String? = nil, q: String? = nil, fields: String? = nil) {
            self.includeSpamTrash = includeSpamTrash
            self.labelIds = labelIds
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.q = q
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Threads.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ModifyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Threads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Modify: Hashable, Sendable, JSON.Coded {
        @Named("addLabelIds")
        public var addLabelIds: [String]?
        @Named("removeLabelIds")
        public var removeLabelIds: [String]?

        public init(addLabelIds: [String]? = nil, removeLabelIds: [String]? = nil) {
            self.addLabelIds = addLabelIds
            self.removeLabelIds = removeLabelIds
        }
    }
}

extension GoogleGmailContracts.API.Users.Threads.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TrashQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Threads.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UntrashQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Threads.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension GoogleGmailContracts.API.Users.Threads.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case metadata
        case minimal
    }
}
