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

extension GoogleGmailContracts.API.Users.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Import: Import.Interface, Sendable {
        public protocol Interface {
            var upload: GoogleGmailContracts.API.Users.Messages.Import.Upload { get }
            var resumable: GoogleGmailContracts.API.Users.Messages.Import.Resumable { get }
            func create(
                userId: String,
                _ query: GoogleGmailContracts.API.Users.Messages.Import.Request.CreateQuery,
                _ request: GoogleGmailContracts.API.Users.Messages.Import.Request.Create
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.Message
        }
    }
}

extension GoogleGmailContracts.API.Users.Messages.Import: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Messages.Import.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "messages/import"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Messages.Import.Request.CreateQuery.self)
        HTTP.Body.json(GoogleGmailContracts.API.Users.Messages.Import.Request.Create.self)
    }
}

extension GoogleGmailContracts.API.Users.Messages.Import {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Messages.Import.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var deleted: Bool?
        @Named("internalDateSource")
        public var internalDateSource: GoogleGmailContracts.API.Users.Messages.Import.Request.CreateQuery.InternalDateSource?
        @Named("neverMarkSpam")
        public var neverMarkSpam: Bool?
        @Named("processForCalendar")
        public var processForCalendar: Bool?
        public var fields: String?

        public init(
            deleted: Bool? = nil,
            internalDateSource: GoogleGmailContracts.API.Users.Messages.Import.Request.CreateQuery.InternalDateSource? = nil,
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

extension GoogleGmailContracts.API.Users.Messages.Import.Request {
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

extension GoogleGmailContracts.API.Users.Messages.Import.Request.CreateQuery.InternalDateSource {
    public var description: String { rawValue }
}

extension GoogleGmailContracts.API.Users.Messages.Import.Request.CreateQuery {
    public enum InternalDateSource: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case receivedTime
        case dateHeader
    }
}
