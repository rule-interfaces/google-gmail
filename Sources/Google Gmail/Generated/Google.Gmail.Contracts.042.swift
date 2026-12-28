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
    public struct Import: Import.Interface, Sendable {
        public protocol Interface {
            func send(
                url: IETF.RFC.`3986`.URI,
                _ headers: GoogleGmailContracts.API.Resumable.Users.Messages.Import.Request.SendHeaders,
                _ request: HTTP.Body.Media
            ) async throws(Google.Gmail.Failure)
                -> HTTP.Reply.Message<GoogleGmailContracts.API.Resumable.Users.Messages.Import.Reply.SendHeaders, GoogleGmailContracts.API.Resumable.Users.Messages.Import.Reply.SendReply>
        }
    }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Import: HTTP.Interface {}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Import.Send: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Target.Address()
        HTTP.Header.record(GoogleGmailContracts.API.Resumable.Users.Messages.Import.Request.SendHeaders.self)
        HTTP.Body.Media.Coder()
    }

    public static var isAddressed: Bool { true }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GoogleGmailContracts.API.Resumable.Users.Messages.Import.Reply.SendHeaders>,
                HTTP.Reply.Cases<GoogleGmailContracts.API.Resumable.Users.Messages.Import.Reply.SendReply>
            >,
            Google.Gmail.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(GoogleGmailContracts.API.Resumable.Users.Messages.Import.Reply.SendHeaders.self),
                GoogleGmailContracts.API.Resumable.Users.Messages.Import.Reply.SendReply.coder,
                redirects: true
            ),
            or: Google.Gmail.Failure.refusal
        )
    }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Import {
    public enum Request {}
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Import.Request {
    public struct SendHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentRange: String?

        public init(contentRange: String? = nil) {
            self.contentRange = contentRange
        }
    }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Import {
    public enum Reply {}
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Import.Reply {
    public struct SendHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var range: String?

        public init(range: String? = nil) {
            self.range = range
        }
    }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Import.Reply {
    public enum SendReply: Hashable, Sendable {
        case ok(Google.Gmail.Message)
        case created(Google.Gmail.Message)
        case status308
    }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Import.Request.SendHeaders {
    public static var names: [String] { ["Content-Range"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentRange: values.contentRange)
    }

    public var values: Values { .init(contentRange: contentRange) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Import.Request.SendHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Range")
        public var contentRange: String?

        public init(contentRange: String? = nil) {
            self.contentRange = contentRange
        }
    }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Import.Reply.SendHeaders {
    public static var names: [String] { ["Range"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(range: values.range)
    }

    public var values: Values { .init(range: range) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Import.Reply.SendHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Range")
        public var range: String?

        public init(range: String? = nil) {
            self.range = range
        }
    }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages.Import.Reply.SendReply {
    static var coder: HTTP.Reply.Cases<GoogleGmailContracts.API.Resumable.Users.Messages.Import.Reply.SendReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(Google.Gmail.Message.coder).parse(&reply))
                case 201: .created(try HTTP.Reply.JSON(Google.Gmail.Message.coder).parse(&reply))
                case 308: .status308
                default: throw .malformed
                }
            },
            writing: { (value: GoogleGmailContracts.API.Resumable.Users.Messages.Import.Reply.SendReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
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
