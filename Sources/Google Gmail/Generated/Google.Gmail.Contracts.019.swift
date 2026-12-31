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
    public struct Profile: Profile.Interface, Sendable {
        public protocol Interface {
            func get(userId: String, _ query: GoogleGmailContracts.API.Users.Profile.Request.GetQuery) async throws(Google.Gmail.Failure) -> Google.Gmail.Profile
        }
    }
}

extension GoogleGmailContracts.API.Users.Profile: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Profile.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "profile"
        HTTP.Query.form(GoogleGmailContracts.API.Users.Profile.Request.GetQuery.self)
    }
}

extension GoogleGmailContracts.API.Users.Profile {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Profile.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
