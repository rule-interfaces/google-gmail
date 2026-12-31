import Coder_Macros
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

extension GoogleGmailContracts.API.Users.Messages.Import {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func multipart(
                userId: String,
                _ query: GoogleGmailContracts.API.Users.Messages.Import.Upload.Request.MultipartQuery,
                _ request: HTTP.Body.Multipart.Related<Google.Gmail.Message>
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.Message
            func create(
                userId: String,
                _ query: GoogleGmailContracts.API.Users.Messages.Import.Upload.Request.CreateQuery,
                _ request: HTTP.Body.Media
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.Message
        }
    }
}

extension GoogleGmailContracts.API.Users.Messages.Import.Upload: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Messages.Import.Upload.Multipart: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/gmail/v1/users"
        \.userId
        "messages/import"
        HTTP.Query.Pair("uploadType", "multipart")
        HTTP.Query.form(GoogleGmailContracts.API.Users.Messages.Import.Upload.Request.MultipartQuery.self)
        HTTP.Body.related(HTTP.Body.JSON(Google.Gmail.Message.coder))
    }
}

extension GoogleGmailContracts.API.Users.Messages.Import.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/gmail/v1/users"
        \.userId
        "messages/import"
        HTTP.Query.Pair("uploadType", "media")
        HTTP.Query.form(GoogleGmailContracts.API.Users.Messages.Import.Upload.Request.CreateQuery.self)
        HTTP.Body.Media.Coder()
    }
}

extension GoogleGmailContracts.API.Users.Messages.Import.Upload {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Messages.Import.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MultipartQuery: Hashable, Sendable, Form.Coded {
        public var deleted: Bool?
        @Named("internalDateSource")
        public var internalDateSource: GoogleGmailContracts.API.Users.Messages.Import.Upload.Request.MultipartQuery.InternalDateSource?
        @Named("neverMarkSpam")
        public var neverMarkSpam: Bool?
        @Named("processForCalendar")
        public var processForCalendar: Bool?
        public var fields: String?

        public init(
            deleted: Bool? = nil,
            internalDateSource: GoogleGmailContracts.API.Users.Messages.Import.Upload.Request.MultipartQuery.InternalDateSource? = nil,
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

extension GoogleGmailContracts.API.Users.Messages.Import.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var deleted: Bool?
        @Named("internalDateSource")
        public var internalDateSource: GoogleGmailContracts.API.Users.Messages.Import.Upload.Request.CreateQuery.InternalDateSource?
        @Named("neverMarkSpam")
        public var neverMarkSpam: Bool?
        @Named("processForCalendar")
        public var processForCalendar: Bool?
        public var fields: String?

        public init(
            deleted: Bool? = nil,
            internalDateSource: GoogleGmailContracts.API.Users.Messages.Import.Upload.Request.CreateQuery.InternalDateSource? = nil,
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

extension GoogleGmailContracts.API.Users.Messages.Import.Upload.Request.MultipartQuery.InternalDateSource {
    public var description: String { rawValue }
}

extension GoogleGmailContracts.API.Users.Messages.Import.Upload.Request.MultipartQuery {
    public enum InternalDateSource: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case receivedTime
        case dateHeader
    }
}

extension GoogleGmailContracts.API.Users.Messages.Import.Upload.Request.CreateQuery.InternalDateSource {
    public var description: String { rawValue }
}

extension GoogleGmailContracts.API.Users.Messages.Import.Upload.Request.CreateQuery {
    public enum InternalDateSource: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case receivedTime
        case dateHeader
    }
}
