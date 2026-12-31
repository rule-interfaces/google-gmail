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

extension GoogleGmailContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var drafts: GoogleGmailContracts.API.Users.Drafts { get }
            var messages: GoogleGmailContracts.API.Users.Messages { get }
            var profile: GoogleGmailContracts.API.Users.Profile { get }
            var history: GoogleGmailContracts.API.Users.History { get }
            var labels: GoogleGmailContracts.API.Users.Labels { get }
            var settings: GoogleGmailContracts.API.Users.Settings { get }
            var threads: GoogleGmailContracts.API.Users.Threads { get }
            func stop(userId: String) async throws(Google.Gmail.Failure)
            func watch(
                userId: String,
                _ query: GoogleGmailContracts.API.Users.Request.WatchQuery,
                _ request: GoogleGmailContracts.API.Users.Request.Watch
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.WatchResponse
        }
    }
}

extension GoogleGmailContracts.API.Users: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Stop: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "stop"
    }
}

extension GoogleGmailContracts.API.Users.Watch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "watch"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Request.WatchQuery.self)
        HTTP.Body.json(GoogleGmailContracts.API.Users.Request.Watch.self)
    }
}

extension GoogleGmailContracts.API.Users {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct WatchQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Watch: Hashable, Sendable, JSON.Coded {
        @Named("labelFilterAction")
        public var labelFilterAction: GoogleGmailContracts.API.Users.Request.Watch.LabelFilterAction?
        @Named("labelFilterBehavior")
        public var labelFilterBehavior: GoogleGmailContracts.API.Users.Request.Watch.LabelFilterBehavior?
        @Named("labelIds")
        public var labelIds: [String]?
        @Named("topicName")
        public var topicName: String?

        public init(
            labelFilterAction: GoogleGmailContracts.API.Users.Request.Watch.LabelFilterAction? = nil,
            labelFilterBehavior: GoogleGmailContracts.API.Users.Request.Watch.LabelFilterBehavior? = nil,
            labelIds: [String]? = nil,
            topicName: String? = nil
        ) {
            self.labelFilterAction = labelFilterAction
            self.labelFilterBehavior = labelFilterBehavior
            self.labelIds = labelIds
            self.topicName = topicName
        }
    }
}

extension GoogleGmailContracts.API.Users.Request.Watch.LabelFilterAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "include": .include
            case "exclude": .exclude
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .include: "include"
        case .exclude: "exclude"
        case .other(let value): value
        }
    }
}

extension GoogleGmailContracts.API.Users.Request.Watch.LabelFilterBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "include": .include
            case "exclude": .exclude
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .include: "include"
        case .exclude: "exclude"
        case .other(let value): value
        }
    }
}

extension GoogleGmailContracts.API.Users.Request.Watch {
    public enum LabelFilterAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case include
        case exclude
        case other(String)
    }
}

extension GoogleGmailContracts.API.Users.Request.Watch {
    public enum LabelFilterBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case include
        case exclude
        case other(String)
    }
}
