public import Coder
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
import JSON

extension GoogleGmailContracts.API.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct History: History.Interface, Sendable {
        public protocol Interface {
            func list(userId: String, _ query: GoogleGmailContracts.API.Users.History.Request.ListQuery) async throws(Google.Gmail.Failure) -> Google.Gmail.ListHistoryResponse
        }
    }
}

extension GoogleGmailContracts.API.Users.History: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.History.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "history"
        HTTP.Query.form(GoogleGmailContracts.API.Users.History.Request.ListQuery.self)
    }
}

extension GoogleGmailContracts.API.Users.History {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.History.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("historyTypes")
        public var historyTypes: [GoogleGmailContracts.API.Users.History.Request.ListQuery.HistoryTypes]?
        @Named("labelId")
        public var labelId: String?
        @Named("maxResults")
        public var maxResults: UInt32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("startHistoryId")
        public var startHistoryId: Coder::Coder.Text<UInt64>?
        public var fields: String?

        public init(
            historyTypes: [GoogleGmailContracts.API.Users.History.Request.ListQuery.HistoryTypes]? = nil,
            labelId: String? = nil,
            maxResults: UInt32? = nil,
            pageToken: String? = nil,
            startHistoryId: Coder::Coder.Text<UInt64>? = nil,
            fields: String? = nil
        ) {
            self.historyTypes = historyTypes
            self.labelId = labelId
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.startHistoryId = startHistoryId
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.History.Request.ListQuery.HistoryTypes {
    public var description: String { rawValue }
}

extension GoogleGmailContracts.API.Users.History.Request.ListQuery {
    public enum HistoryTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case messageAdded
        case messageDeleted
        case labelAdded
        case labelRemoved
    }
}
