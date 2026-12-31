public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4648
public import Form_Macros
public import Google_Gmail_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_4648
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension GoogleGmailContracts.API.Users.Messages.Import {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resumable: Resumable.Interface, Sendable {
        public protocol Interface {
            func create(
                userId: String,
                _ query: GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.CreateQuery,
                _ headers: GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.CreateHeaders,
                _ request: GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.Create
            ) async throws(Google.Gmail.Failure) -> HTTP.Reply.Message<GoogleGmailContracts.API.Users.Messages.Import.Resumable.Reply.CreateHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension GoogleGmailContracts.API.Users.Messages.Import.Resumable: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Messages.Import.Resumable.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "resumable/upload/gmail/v1/users"
        \.userId
        "messages/import"
        HTTP.Query.Pair("uploadType", "resumable")
        HTTP.Query.form(GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.CreateQuery.self)
        HTTP.Header.record(GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.CreateHeaders.self)
        HTTP.Body.json(GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GoogleGmailContracts.API.Users.Messages.Import.Resumable.Reply.CreateHeaders>, HTTP.Reply.Nothing>,
            Google.Gmail.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GoogleGmailContracts.API.Users.Messages.Import.Resumable.Reply.CreateHeaders.self), HTTP.Reply.Nothing()), or: Google.Gmail.Failure.refusal)
    }
}

extension GoogleGmailContracts.API.Users.Messages.Import.Resumable {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var deleted: Bool?
        @Named("internalDateSource")
        public var internalDateSource: GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.CreateQuery.InternalDateSource?
        @Named("neverMarkSpam")
        public var neverMarkSpam: Bool?
        @Named("processForCalendar")
        public var processForCalendar: Bool?
        public var fields: String?

        public init(
            deleted: Bool? = nil,
            internalDateSource: GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.CreateQuery.InternalDateSource? = nil,
            neverMarkSpam: Bool? = nil,
            processForCalendar: Bool? = nil,
            fields: String? = nil
        ) {
            self.deleted = deleted
            self.internalDateSource = internalDateSource
            self.neverMarkSpam = neverMarkSpam
            self.processForCalendar = processForCalendar
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xUploadContentType: String?
        public var xUploadContentLength: Int64?

        public init(xUploadContentType: String? = nil, xUploadContentLength: Int64? = nil) {
            self.xUploadContentType = xUploadContentType
            self.xUploadContentLength = xUploadContentLength
        }
    }
}

extension GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request {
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

extension GoogleGmailContracts.API.Users.Messages.Import.Resumable {
    public enum Reply {}
}

extension GoogleGmailContracts.API.Users.Messages.Import.Resumable.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var location: String

        public init(location: String) {
            self.location = location
        }
    }
}

extension GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.CreateQuery.InternalDateSource {
    public var description: String { rawValue }
}

extension GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.CreateQuery {
    public enum InternalDateSource: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case receivedTime
        case dateHeader
    }
}

extension GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.CreateHeaders {
    public static var names: [String] { ["X-Upload-Content-Type", "X-Upload-Content-Length"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xUploadContentType: values.xUploadContentType, xUploadContentLength: values.xUploadContentLength)
    }

    public var values: Values { .init(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.CreateHeaders {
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

extension GoogleGmailContracts.API.Users.Messages.Import.Resumable.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleGmailContracts.API.Users.Messages.Import.Resumable.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String

        public init(location: String) {
            self.location = location
        }
    }
}
