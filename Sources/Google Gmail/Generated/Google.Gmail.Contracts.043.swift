import Coder_Macros
public import Form
public import Form_Macros
public import Google_Gmail_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
import JSON

extension GoogleGmailContracts.API.Resumable.Users.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Send: Send.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                url: IETF.RFC.`3986`.URI,
                _ headers: GoogleGmailContracts.API.Resumable.Users.Messages.Send.RequestValues.CallAsFunctionHeaders,
                _ request: HTTP.Body.Media
            ) async throws(Google.Gmail.Failure)
                -> HTTP.Reply.Message<
                    GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.CallAsFunctionHeaders,
                    GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.CallAsFunctionReply
                >
            func send(
                url: IETF.RFC.`3986`.URI,
                _ headers: GoogleGmailContracts.API.Resumable.Users.Messages.Send.RequestValues.SendHeaders,
                _ request: HTTP.Body.Media
            ) async throws(Google.Gmail.Failure)
                -> HTTP.Reply.Message<GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.SendHeaders, GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.SendReply>
        }
    }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Send: HTTP.Interface {}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Send.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Target.Address()
        HTTP.Header.record(GoogleGmailContracts.API.Resumable.Users.Messages.Send.RequestValues.CallAsFunctionHeaders.self)
        HTTP.Body.Media.Coder()
    }

    public static var isAddressed: Bool { true }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.CallAsFunctionHeaders>,
                HTTP.Reply.Cases<GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.CallAsFunctionReply>
            >,
            Google.Gmail.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.CallAsFunctionHeaders.self),
                GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.CallAsFunctionReply.coder,
                redirects: true
            ),
            or: Google.Gmail.Failure.refusal
        )
    }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Send.Send: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Target.Address()
        HTTP.Header.record(GoogleGmailContracts.API.Resumable.Users.Messages.Send.RequestValues.SendHeaders.self)
        HTTP.Body.Media.Coder()
    }

    public static var isAddressed: Bool { true }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.SendHeaders>,
                HTTP.Reply.Cases<GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.SendReply>
            >,
            Google.Gmail.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.SendHeaders.self),
                GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.SendReply.coder,
                redirects: true
            ),
            or: Google.Gmail.Failure.refusal
        )
    }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Send {
    public enum RequestValues {}
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Send.RequestValues {
    public struct CallAsFunctionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentRange: String?

        public init(contentRange: String? = nil) {
            self.contentRange = contentRange
        }
    }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Send.RequestValues {
    public struct SendHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentRange: String?

        public init(contentRange: String? = nil) {
            self.contentRange = contentRange
        }
    }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Send {
    public enum Reply {}
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply {
    public struct CallAsFunctionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var range: String?

        public init(range: String? = nil) {
            self.range = range
        }
    }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply {
    public enum CallAsFunctionReply: Hashable, Sendable {
        case ok(Google.Gmail.Message)
        case created(Google.Gmail.Message)
        case status308
    }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply {
    public struct SendHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var range: String?

        public init(range: String? = nil) {
            self.range = range
        }
    }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply {
    public enum SendReply: Hashable, Sendable {
        case ok(Google.Gmail.Message)
        case created(Google.Gmail.Message)
        case status308
    }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Send.RequestValues.CallAsFunctionHeaders {
    public static var names: [String] { ["Content-Range"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentRange: values.contentRange)
    }

    public var values: Values { .init(contentRange: contentRange) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Send.RequestValues.CallAsFunctionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Range")
        public var contentRange: String?

        public init(contentRange: String? = nil) {
            self.contentRange = contentRange
        }
    }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.CallAsFunctionHeaders {
    public static var names: [String] { ["Range"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(range: values.range)
    }

    public var values: Values { .init(range: range) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.CallAsFunctionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Range")
        public var range: String?

        public init(range: String? = nil) {
            self.range = range
        }
    }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.CallAsFunctionReply {
    static var coder: HTTP.Reply.Cases<GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.CallAsFunctionReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(Google.Gmail.Message.coder).parse(&reply))
                case 201: .created(try HTTP.Reply.JSON(Google.Gmail.Message.coder).parse(&reply))
                case 308: .status308
                default: throw .malformed
                }
            },
            writing: { (value: GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.CallAsFunctionReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(Google.Gmail.Message.coder).serialize(value, into: &reply)
                case (.created(let value), 201): try HTTP.Reply.JSON(Google.Gmail.Message.coder).serialize(value, into: &reply)
                case (.status308, 308): break
                default: throw .unprintable
                }
            }
        )
    }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Send.RequestValues.SendHeaders {
    public static var names: [String] { ["Content-Range"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentRange: values.contentRange)
    }

    public var values: Values { .init(contentRange: contentRange) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Send.RequestValues.SendHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Range")
        public var contentRange: String?

        public init(contentRange: String? = nil) {
            self.contentRange = contentRange
        }
    }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.SendHeaders {
    public static var names: [String] { ["Range"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(range: values.range)
    }

    public var values: Values { .init(range: range) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.SendHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Range")
        public var range: String?

        public init(range: String? = nil) {
            self.range = range
        }
    }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.SendReply {
    static var coder: HTTP.Reply.Cases<GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.SendReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(Google.Gmail.Message.coder).parse(&reply))
                case 201: .created(try HTTP.Reply.JSON(Google.Gmail.Message.coder).parse(&reply))
                case 308: .status308
                default: throw .malformed
                }
            },
            writing: { (value: GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.SendReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(Google.Gmail.Message.coder).serialize(value, into: &reply)
                case (.created(let value), 201): try HTTP.Reply.JSON(Google.Gmail.Message.coder).serialize(value, into: &reply)
                case (.status308, 308): break
                default: throw .unprintable
                }
            }
        )
    }
}
