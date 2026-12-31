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
    public struct Labels: Labels.Interface, Sendable {
        public protocol Interface {
            func list(userId: String, _ query: GoogleGmailContracts.API.Users.Labels.Request.ListQuery) async throws(Google.Gmail.Failure) -> Google.Gmail.ListLabelsResponse
            func create(
                userId: String,
                _ query: GoogleGmailContracts.API.Users.Labels.Request.CreateQuery,
                _ request: GoogleGmailContracts.API.Users.Labels.Request.Create
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.Label
            func get(userId: String, id: String, _ query: GoogleGmailContracts.API.Users.Labels.Request.GetQuery) async throws(Google.Gmail.Failure) -> Google.Gmail.Label
            func replace(
                userId: String,
                id: String,
                _ query: GoogleGmailContracts.API.Users.Labels.Request.ReplaceQuery,
                _ request: GoogleGmailContracts.API.Users.Labels.Request.Replace
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.Label
            func update(
                userId: String,
                id: String,
                _ query: GoogleGmailContracts.API.Users.Labels.Request.UpdateQuery,
                _ request: GoogleGmailContracts.API.Users.Labels.Request.Update
            ) async throws(Google.Gmail.Failure) -> Google.Gmail.Label
            func delete(userId: String, id: String) async throws(Google.Gmail.Failure)
        }
    }
}

extension GoogleGmailContracts.API.Users.Labels: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Labels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "labels"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Labels.Request.ListQuery.self)
    }
}

extension GoogleGmailContracts.API.Users.Labels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "labels"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Labels.Request.CreateQuery.self)
        HTTP.Body.json(GoogleGmailContracts.API.Users.Labels.Request.Create.self)
    }
}

extension GoogleGmailContracts.API.Users.Labels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "labels"
        \.id
        HTTP.Query.form(GoogleGmailContracts.API.Users.Labels.Request.GetQuery.self)
    }
}

extension GoogleGmailContracts.API.Users.Labels.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "gmail/v1/users"
        \.userId
        "labels"
        \.id
        HTTP.Query.form(GoogleGmailContracts.API.Users.Labels.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleGmailContracts.API.Users.Labels.Request.Replace.self)
    }
}

extension GoogleGmailContracts.API.Users.Labels.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "gmail/v1/users"
        \.userId
        "labels"
        \.id
        HTTP.Query.form(GoogleGmailContracts.API.Users.Labels.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleGmailContracts.API.Users.Labels.Request.Update.self)
    }
}

extension GoogleGmailContracts.API.Users.Labels.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "gmail/v1/users"
        \.userId
        "labels"
        \.id
    }
}

extension GoogleGmailContracts.API.Users.Labels {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Labels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Labels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Labels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var color: Google.Gmail.LabelColor?
        public var id: String?
        @Named("labelListVisibility")
        public var labelListVisibility: GoogleGmailContracts.API.Users.Labels.Request.Create.LabelListVisibility?
        @Named("messageListVisibility")
        public var messageListVisibility: GoogleGmailContracts.API.Users.Labels.Request.Create.MessageListVisibility?
        @Named("messagesTotal")
        public var messagesTotal: Int32?
        @Named("messagesUnread")
        public var messagesUnread: Int32?
        public var name: String?
        @Named("threadsTotal")
        public var threadsTotal: Int32?
        @Named("threadsUnread")
        public var threadsUnread: Int32?
        public var type: GoogleGmailContracts.API.Users.Labels.Request.Create.TypeValue?

        public init(
            color: Google.Gmail.LabelColor? = nil,
            id: String? = nil,
            labelListVisibility: GoogleGmailContracts.API.Users.Labels.Request.Create.LabelListVisibility? = nil,
            messageListVisibility: GoogleGmailContracts.API.Users.Labels.Request.Create.MessageListVisibility? = nil,
            messagesTotal: Int32? = nil,
            messagesUnread: Int32? = nil,
            name: String? = nil,
            threadsTotal: Int32? = nil,
            threadsUnread: Int32? = nil,
            type: GoogleGmailContracts.API.Users.Labels.Request.Create.TypeValue? = nil
        ) {
            self.color = color
            self.id = id
            self.labelListVisibility = labelListVisibility
            self.messageListVisibility = messageListVisibility
            self.messagesTotal = messagesTotal
            self.messagesUnread = messagesUnread
            self.name = name
            self.threadsTotal = threadsTotal
            self.threadsUnread = threadsUnread
            self.type = type
        }
    }
}

extension GoogleGmailContracts.API.Users.Labels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Labels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Labels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var color: Google.Gmail.LabelColor?
        public var id: String?
        @Named("labelListVisibility")
        public var labelListVisibility: GoogleGmailContracts.API.Users.Labels.Request.Replace.LabelListVisibility?
        @Named("messageListVisibility")
        public var messageListVisibility: GoogleGmailContracts.API.Users.Labels.Request.Replace.MessageListVisibility?
        @Named("messagesTotal")
        public var messagesTotal: Int32?
        @Named("messagesUnread")
        public var messagesUnread: Int32?
        public var name: String?
        @Named("threadsTotal")
        public var threadsTotal: Int32?
        @Named("threadsUnread")
        public var threadsUnread: Int32?
        public var type: GoogleGmailContracts.API.Users.Labels.Request.Replace.TypeValue?

        public init(
            color: Google.Gmail.LabelColor? = nil,
            id: String? = nil,
            labelListVisibility: GoogleGmailContracts.API.Users.Labels.Request.Replace.LabelListVisibility? = nil,
            messageListVisibility: GoogleGmailContracts.API.Users.Labels.Request.Replace.MessageListVisibility? = nil,
            messagesTotal: Int32? = nil,
            messagesUnread: Int32? = nil,
            name: String? = nil,
            threadsTotal: Int32? = nil,
            threadsUnread: Int32? = nil,
            type: GoogleGmailContracts.API.Users.Labels.Request.Replace.TypeValue? = nil
        ) {
            self.color = color
            self.id = id
            self.labelListVisibility = labelListVisibility
            self.messageListVisibility = messageListVisibility
            self.messagesTotal = messagesTotal
            self.messagesUnread = messagesUnread
            self.name = name
            self.threadsTotal = threadsTotal
            self.threadsUnread = threadsUnread
            self.type = type
        }
    }
}

extension GoogleGmailContracts.API.Users.Labels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleGmailContracts.API.Users.Labels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var color: Google.Gmail.LabelColor?
        public var id: String?
        @Named("labelListVisibility")
        public var labelListVisibility: GoogleGmailContracts.API.Users.Labels.Request.Update.LabelListVisibility?
        @Named("messageListVisibility")
        public var messageListVisibility: GoogleGmailContracts.API.Users.Labels.Request.Update.MessageListVisibility?
        @Named("messagesTotal")
        public var messagesTotal: Int32?
        @Named("messagesUnread")
        public var messagesUnread: Int32?
        public var name: String?
        @Named("threadsTotal")
        public var threadsTotal: Int32?
        @Named("threadsUnread")
        public var threadsUnread: Int32?
        public var type: GoogleGmailContracts.API.Users.Labels.Request.Update.TypeValue?

        public init(
            color: Google.Gmail.LabelColor? = nil,
            id: String? = nil,
            labelListVisibility: GoogleGmailContracts.API.Users.Labels.Request.Update.LabelListVisibility? = nil,
            messageListVisibility: GoogleGmailContracts.API.Users.Labels.Request.Update.MessageListVisibility? = nil,
            messagesTotal: Int32? = nil,
            messagesUnread: Int32? = nil,
            name: String? = nil,
            threadsTotal: Int32? = nil,
            threadsUnread: Int32? = nil,
            type: GoogleGmailContracts.API.Users.Labels.Request.Update.TypeValue? = nil
        ) {
            self.color = color
            self.id = id
            self.labelListVisibility = labelListVisibility
            self.messageListVisibility = messageListVisibility
            self.messagesTotal = messagesTotal
            self.messagesUnread = messagesUnread
            self.name = name
            self.threadsTotal = threadsTotal
            self.threadsUnread = threadsUnread
            self.type = type
        }
    }
}

extension GoogleGmailContracts.API.Users.Labels.Request.Create.LabelListVisibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "labelShow": .labelShow
            case "labelShowIfUnread": .labelShowIfUnread
            case "labelHide": .labelHide
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .labelShow: "labelShow"
        case .labelShowIfUnread: "labelShowIfUnread"
        case .labelHide: "labelHide"
        case .other(let value): value
        }
    }
}

extension GoogleGmailContracts.API.Users.Labels.Request.Create.MessageListVisibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "show": .show
            case "hide": .hide
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .show: "show"
        case .hide: "hide"
        case .other(let value): value
        }
    }
}

extension GoogleGmailContracts.API.Users.Labels.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension GoogleGmailContracts.API.Users.Labels.Request.Create {
    public enum LabelListVisibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case labelShow
        case labelShowIfUnread
        case labelHide
        case other(String)
    }
}

extension GoogleGmailContracts.API.Users.Labels.Request.Create {
    public enum MessageListVisibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case show
        case hide
        case other(String)
    }
}

extension GoogleGmailContracts.API.Users.Labels.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case user
        case other(String)
    }
}

extension GoogleGmailContracts.API.Users.Labels.Request.Replace.LabelListVisibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "labelShow": .labelShow
            case "labelShowIfUnread": .labelShowIfUnread
            case "labelHide": .labelHide
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .labelShow: "labelShow"
        case .labelShowIfUnread: "labelShowIfUnread"
        case .labelHide: "labelHide"
        case .other(let value): value
        }
    }
}

extension GoogleGmailContracts.API.Users.Labels.Request.Replace.MessageListVisibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "show": .show
            case "hide": .hide
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .show: "show"
        case .hide: "hide"
        case .other(let value): value
        }
    }
}

extension GoogleGmailContracts.API.Users.Labels.Request.Replace.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension GoogleGmailContracts.API.Users.Labels.Request.Replace {
    public enum LabelListVisibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case labelShow
        case labelShowIfUnread
        case labelHide
        case other(String)
    }
}

extension GoogleGmailContracts.API.Users.Labels.Request.Replace {
    public enum MessageListVisibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case show
        case hide
        case other(String)
    }
}

extension GoogleGmailContracts.API.Users.Labels.Request.Replace {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case user
        case other(String)
    }
}

extension GoogleGmailContracts.API.Users.Labels.Request.Update.LabelListVisibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "labelShow": .labelShow
            case "labelShowIfUnread": .labelShowIfUnread
            case "labelHide": .labelHide
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .labelShow: "labelShow"
        case .labelShowIfUnread: "labelShowIfUnread"
        case .labelHide: "labelHide"
        case .other(let value): value
        }
    }
}

extension GoogleGmailContracts.API.Users.Labels.Request.Update.MessageListVisibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "show": .show
            case "hide": .hide
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .show: "show"
        case .hide: "hide"
        case .other(let value): value
        }
    }
}

extension GoogleGmailContracts.API.Users.Labels.Request.Update.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension GoogleGmailContracts.API.Users.Labels.Request.Update {
    public enum LabelListVisibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case labelShow
        case labelShowIfUnread
        case labelHide
        case other(String)
    }
}

extension GoogleGmailContracts.API.Users.Labels.Request.Update {
    public enum MessageListVisibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case show
        case hide
        case other(String)
    }
}

extension GoogleGmailContracts.API.Users.Labels.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case user
        case other(String)
    }
}
