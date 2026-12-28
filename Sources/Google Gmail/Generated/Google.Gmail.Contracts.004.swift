public import Google_Gmail_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleGmailContracts.API.Users.Drafts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Send: Send.Interface, Sendable {
        public protocol Interface {
            var upload: GoogleGmailContracts.API.Users.Drafts.Send.Upload { get }
            var resumable: GoogleGmailContracts.API.Users.Drafts.Send.Resumable { get }
            func create(userId: String, _ request: GoogleGmailContracts.API.Users.Drafts.Send.Request.Create) async throws(Google.Gmail.Failure) -> Google.Gmail.Message
        }
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Send: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Drafts.Send.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "drafts/send"
        HTTP.Body.json(GoogleGmailContracts.API.Users.Drafts.Send.Request.Create.self)
    }
}

extension GoogleGmailContracts.API.Users.Drafts.Send {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Drafts.Send.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var message: Google.Gmail.Message?

        public init(id: String? = nil, message: Google.Gmail.Message? = nil) {
            self.id = id
            self.message = message
        }
    }
}
