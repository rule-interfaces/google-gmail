public import Google_Gmail_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleGmailContracts.API.Users.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Filters: Filters.Interface, Sendable {
        public protocol Interface {
            func list(userId: String) async throws(Google.Gmail.Failure) -> Google.Gmail.ListFiltersResponse
            func create(userId: String, _ request: GoogleGmailContracts.API.Users.Settings.Filters.Request.Create) async throws(Google.Gmail.Failure) -> Google.Gmail.Filter
            func get(userId: String, id: String) async throws(Google.Gmail.Failure) -> Google.Gmail.Filter
            func delete(userId: String, id: String) async throws(Google.Gmail.Failure)
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Filters: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Settings.Filters.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "settings/filters"
    }
}

extension GoogleGmailContracts.API.Users.Settings.Filters.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "gmail/v1/users"
        \.userId
        "settings/filters"
        HTTP.Body.json(GoogleGmailContracts.API.Users.Settings.Filters.Request.Create.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.Filters.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "settings/filters"
        \.id
    }
}

extension GoogleGmailContracts.API.Users.Settings.Filters.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "gmail/v1/users"
        \.userId
        "settings/filters"
        \.id
    }
}

extension GoogleGmailContracts.API.Users.Settings.Filters {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Settings.Filters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var action: Google.Gmail.FilterAction?
        public var criteria: Google.Gmail.FilterCriteria?
        public var id: String?

        public init(action: Google.Gmail.FilterAction? = nil, criteria: Google.Gmail.FilterCriteria? = nil, id: String? = nil) {
            self.action = action
            self.criteria = criteria
            self.id = id
        }
    }
}
