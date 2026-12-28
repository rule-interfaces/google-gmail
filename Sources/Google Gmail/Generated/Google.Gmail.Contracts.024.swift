import Coder_Macros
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
    public struct Language: Language.Interface, Sendable {
        public protocol Interface {
            func get(userId: String) async throws(Google.Gmail.Failure) -> Google.Gmail.LanguageSettings
            func replace(userId: String, _ request: GoogleGmailContracts.API.Users.Settings.Language.Request.Replace) async throws(Google.Gmail.Failure) -> Google.Gmail.LanguageSettings
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Language: HTTP.Interface {}

extension GoogleGmailContracts.API.Users.Settings.Language.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gmail/v1/users"
        \.userId
        "settings/language"
    }
}

extension GoogleGmailContracts.API.Users.Settings.Language.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "gmail/v1/users"
        \.userId
        "settings/language"
        HTTP.Body.json(GoogleGmailContracts.API.Users.Settings.Language.Request.Replace.self)
    }
}

extension GoogleGmailContracts.API.Users.Settings.Language {
    public enum Request {}
}

extension GoogleGmailContracts.API.Users.Settings.Language.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("displayLanguage")
        public var displayLanguage: String?

        public init(displayLanguage: String? = nil) {
            self.displayLanguage = displayLanguage
        }
    }
}
