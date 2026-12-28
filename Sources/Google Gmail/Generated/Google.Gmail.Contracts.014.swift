public import Google_Gmail_Types
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleGmailContracts.API.Users.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BatchDelete: BatchDelete.Interface, Sendable {
        public protocol Interface {
            func create(userId: String, _ request: GoogleGmailContracts.API.Users.Messages.BatchDelete.Request.Create) async throws(Google.Gmail.Failure)
        }
    }
}

extension GoogleGmailContracts.API.Users.Messages.BatchDelete: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Messages.BatchDelete.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "messages/batchDelete"
        HTTP.Body.json(GoogleGmailContracts.API.Users.Messages.BatchDelete.Request.Create.self)
    }
}

extension GoogleGmailContracts.API.Users.Messages.BatchDelete {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Messages.BatchDelete.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?

        public init(ids: [String]? = nil) {
            self.ids = ids
        }
    }
}
