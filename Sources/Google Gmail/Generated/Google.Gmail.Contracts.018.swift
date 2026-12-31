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

extension GoogleGmailContracts.API.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            var `import`: GoogleGmailContracts.API.Users.Messages.Import { get }
            var upload: GoogleGmailContracts.API.Users.Messages.Upload { get }
            var send: GoogleGmailContracts.API.Users.Messages.Send { get }
            var batchDelete: GoogleGmailContracts.API.Users.Messages.BatchDelete { get }
            var batchModify: GoogleGmailContracts.API.Users.Messages.BatchModify { get }
            var resumable: GoogleGmailContracts.API.Users.Messages.Resumable { get }
            var attachments: GoogleGmailContracts.API.Users.Messages.Attachments { get }
            func get(userId: String, id: String, _ query: GoogleGmailContracts.API.Users.Messages.Request.GetQuery) async throws(Google.Gmail.Failure) -> Google.Gmail.Message
            func delete(userId: String, id: String) async throws(Google.Gmail.Failure)
            func list(userId: String, _ query: GoogleGmailContracts.API.Users.Messages.Request.ListQuery) async throws(Google.Gmail.Failure) -> Google.Gmail.ListMessagesResponse
            func create(
                userId: String,
                _ query: GoogleGmailContracts.API.Users.Messages.Request.CreateQuery,
                _ request: GoogleGmailContracts.API.Users.Messages.Request.Create
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.Message
            func modify(
                userId: String,
                id: String,
                _ query: GoogleGmailContracts.API.Users.Messages.Request.ModifyQuery,
                _ request: GoogleGmailContracts.API.Users.Messages.Request.Modify
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.Message
            func trash(userId: String, id: String, _ query: GoogleGmailContracts.API.Users.Messages.Request.TrashQuery) async throws(Google.Gmail.Failure) -> Google.Gmail.Message
            func untrash(userId: String, id: String, _ query: GoogleGmailContracts.API.Users.Messages.Request.UntrashQuery) async throws(Google.Gmail.Failure) -> Google.Gmail.Message
        }
    }
}

extension GoogleGmailContracts.API.Users.Messages: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Messages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "messages"
        \.id
        HTTP.Query.form(GoogleGmailContracts.API.Users.Messages.Request.GetQuery.self)
    }
}

extension GoogleGmailContracts.API.Users.Messages.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "gmail/v1/users"
        \.userId
        "messages"
        \.id
    }
}

extension GoogleGmailContracts.API.Users.Messages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "messages"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Messages.Request.ListQuery.self)
    }
}

extension GoogleGmailContracts.API.Users.Messages.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "messages"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Messages.Request.CreateQuery.self)
        HTTP.Body.json(GoogleGmailContracts.API.Users.Messages.Request.Create.self)
    }
}

extension GoogleGmailContracts.API.Users.Messages.Modify: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "messages"
        \.id
        "modify"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Messages.Request.ModifyQuery.self)
        HTTP.Body.json(GoogleGmailContracts.API.Users.Messages.Request.Modify.self)
    }
}

extension GoogleGmailContracts.API.Users.Messages.Trash: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "messages"
        \.id
        "trash"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Messages.Request.TrashQuery.self)
    }
}

extension GoogleGmailContracts.API.Users.Messages.Untrash: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "messages"
        \.id
        "untrash"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Messages.Request.UntrashQuery.self)
    }
}

extension GoogleGmailContracts.API.Users.Messages {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var format: GoogleGmailContracts.API.Users.Messages.Request.GetQuery.Format?
        @Named("metadataHeaders")
        public var metadataHeaders: [String]?
        public var fields: String?

        public init(format: GoogleGmailContracts.API.Users.Messages.Request.GetQuery.Format? = nil, metadataHeaders: [String]? = nil, fields: String? = nil) {
            self.format = format
            self.metadataHeaders = metadataHeaders
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Messages.Request {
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

extension GoogleGmailContracts.API.Users.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var deleted: Bool?
        @Named("internalDateSource")
        public var internalDateSource: GoogleGmailContracts.API.Users.Messages.Request.CreateQuery.InternalDateSource?
        public var fields: String?

        public init(deleted: Bool? = nil, internalDateSource: GoogleGmailContracts.API.Users.Messages.Request.CreateQuery.InternalDateSource? = nil, fields: String? = nil) {
            self.deleted = deleted
            self.internalDateSource = internalDateSource
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Messages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("classificationLabelValues")
        public var classificationLabelValues: [Google.Gmail.ClassificationLabelValue]?
        @Named("historyId")
        public var historyId: Coder::Coder.Text<UInt64>?
        public var id: String?
        @Named("internalDate")
        public var internalDate: Coder::Coder.Text<Int64>?
        @Named("labelIds")
        public var labelIds: [String]?
        public var payload: Google.Gmail.MessagePart?
        public var raw: IETF.RFC.`4648`.Base64.URL.Bytes?
        @Named("sizeEstimate")
        public var sizeEstimate: Int32?
        public var snippet: String?
        @Named("threadId")
        public var threadId: String?

        public init(
            classificationLabelValues: [Google.Gmail.ClassificationLabelValue]? = nil,
            historyId: Coder::Coder.Text<UInt64>? = nil,
            id: String? = nil,
            internalDate: Coder::Coder.Text<Int64>? = nil,
            labelIds: [String]? = nil,
            payload: Google.Gmail.MessagePart? = nil,
            raw: IETF.RFC.`4648`.Base64.URL.Bytes? = nil,
            sizeEstimate: Int32? = nil,
            snippet: String? = nil,
            threadId: String? = nil
        ) {
            self.classificationLabelValues = classificationLabelValues
            self.historyId = historyId
            self.id = id
            self.internalDate = internalDate
            self.labelIds = labelIds
            self.payload = payload
            self.raw = raw
            self.sizeEstimate = sizeEstimate
            self.snippet = snippet
            self.threadId = threadId
        }
    }
}

extension GoogleGmailContracts.API.Users.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ModifyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Messages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Modify: Hashable, Sendable, JSON.Coded {
        @Named("addClassificationLabels")
        public var addClassificationLabels: [Google.Gmail.ClassificationLabelValue]?
        @Named("addLabelIds")
        public var addLabelIds: [String]?
        @Named("removeClassificationLabelIds")
        public var removeClassificationLabelIds: [String]?
        @Named("removeLabelIds")
        public var removeLabelIds: [String]?

        public init(
            addClassificationLabels: [Google.Gmail.ClassificationLabelValue]? = nil,
            addLabelIds: [String]? = nil,
            removeClassificationLabelIds: [String]? = nil,
            removeLabelIds: [String]? = nil
        ) {
            self.addClassificationLabels = addClassificationLabels
            self.addLabelIds = addLabelIds
            self.removeClassificationLabelIds = removeClassificationLabelIds
            self.removeLabelIds = removeLabelIds
        }
    }
}

extension GoogleGmailContracts.API.Users.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TrashQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UntrashQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Messages.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension GoogleGmailContracts.API.Users.Messages.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case minimal
        case full
        case raw
        case metadata
    }
}

extension GoogleGmailContracts.API.Users.Messages.Request.CreateQuery.InternalDateSource {
    public var description: String { rawValue }
}

extension GoogleGmailContracts.API.Users.Messages.Request.CreateQuery {
    public enum InternalDateSource: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case receivedTime
        case dateHeader
    }
}
