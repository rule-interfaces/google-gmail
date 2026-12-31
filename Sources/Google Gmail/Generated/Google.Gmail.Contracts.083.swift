public import Google_Gmail_Types

extension Google.Gmail.Path.User.Settings {
    public struct Language: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Settings {
    public var language: Google.Gmail.Path.User.Settings.Language { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Settings.Language {
    public func get(fields: String? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.LanguageSettings {
        try await self.contract.users.settings.language.get(userId: self.userId, GoogleGmailContracts.API.Users.Settings.Language.Request.GetQuery(fields: fields))
    }

    public func replace(fields: String? = nil, displayLanguage: String? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.LanguageSettings {
        try await self.contract.users.settings.language.replace(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Settings.Language.Request.ReplaceQuery(fields: fields),
            GoogleGmailContracts.API.Users.Settings.Language.Request.Replace(displayLanguage: displayLanguage)
        )
    }
}
