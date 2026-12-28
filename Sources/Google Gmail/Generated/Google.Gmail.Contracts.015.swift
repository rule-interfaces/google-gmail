import Coder_Macros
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
    public struct BatchModify: BatchModify.Interface, Sendable {
        public protocol Interface {
            func create(userId: String, _ request: GoogleGmailContracts.API.Users.Messages.BatchModify.Request.Create) async throws(Google.Gmail.Failure)
        }
    }
}

extension GoogleGmailContracts.API.Users.Messages.BatchModify: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Messages.BatchModify.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "messages/batchModify"
        HTTP.Body.json(GoogleGmailContracts.API.Users.Messages.BatchModify.Request.Create.self)
    }
}

extension GoogleGmailContracts.API.Users.Messages.BatchModify {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Messages.BatchModify.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("addClassificationLabels")
        public var addClassificationLabels: [Google.Gmail.ClassificationLabelValue]?
        @Named("addLabelIds")
        public var addLabelIds: [String]?
        public var ids: [String]?
        @Named("removeClassificationLabelIds")
        public var removeClassificationLabelIds: [String]?
        @Named("removeLabelIds")
        public var removeLabelIds: [String]?

        public init(
            addClassificationLabels: [Google.Gmail.ClassificationLabelValue]? = nil,
            addLabelIds: [String]? = nil,
            ids: [String]? = nil,
            removeClassificationLabelIds: [String]? = nil,
            removeLabelIds: [String]? = nil
        ) {
            self.addClassificationLabels = addClassificationLabels
            self.addLabelIds = addLabelIds
            self.ids = ids
            self.removeClassificationLabelIds = removeClassificationLabelIds
            self.removeLabelIds = removeLabelIds
        }
    }
}
