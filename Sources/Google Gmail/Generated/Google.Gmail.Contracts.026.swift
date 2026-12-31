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
public import JSON
public import JSON_Macros

extension GoogleGmailContracts.API.Users.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vacation: Vacation.Interface, Sendable {
        public protocol Interface {
            func get(userId: String, _ query: GoogleGmailContracts.API.Users.Settings.Vacation.Request.GetQuery) async throws(Google.Gmail.Failure) -> Google.Gmail.VacationSettings
            func replace(
                userId: String,
                _ query: GoogleGmailContracts.API.Users.Settings.Vacation.Request.ReplaceQuery,
                _ request: GoogleGmailContracts.API.Users.Settings.Vacation.Request.Replace
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.VacationSettings
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Vacation: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Settings.Vacation.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "settings/vacation"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Settings.Vacation.Request.GetQuery.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.Vacation.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "gmail/v1/users"
        \.userId
        "settings/vacation"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Settings.Vacation.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleGmailContracts.API.Users.Settings.Vacation.Request.Replace.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.Vacation {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Settings.Vacation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Vacation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Vacation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("enableAutoReply")
        public var enableAutoReply: Bool?
        @Named("endTime")
        public var endTime: Coder::Coder.Text<Int64>?
        @Named("responseBodyHtml")
        public var responseBodyHtml: String?
        @Named("responseBodyPlainText")
        public var responseBodyPlainText: String?
        @Named("responseSubject")
        public var responseSubject: String?
        @Named("restrictToContacts")
        public var restrictToContacts: Bool?
        @Named("restrictToDomain")
        public var restrictToDomain: Bool?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<Int64>?

        public init(
            enableAutoReply: Bool? = nil,
            endTime: Coder::Coder.Text<Int64>? = nil,
            responseBodyHtml: String? = nil,
            responseBodyPlainText: String? = nil,
            responseSubject: String? = nil,
            restrictToContacts: Bool? = nil,
            restrictToDomain: Bool? = nil,
            startTime: Coder::Coder.Text<Int64>? = nil
        ) {
            self.enableAutoReply = enableAutoReply
            self.endTime = endTime
            self.responseBodyHtml = responseBodyHtml
            self.responseBodyPlainText = responseBodyPlainText
            self.responseSubject = responseSubject
            self.restrictToContacts = restrictToContacts
            self.restrictToDomain = restrictToDomain
            self.startTime = startTime
        }
    }
}
