public import Google_Gmail_Types

extension Google.Gmail.Path.User.Settings {
    public struct Pop: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Settings {
    public var pop: Google.Gmail.Path.User.Settings.Pop { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Settings.Pop {
    public func get(fields: String? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.PopSettings {
        try await self.contract.users.settings.pop.get(userId: self.userId, GoogleGmailContracts.API.Users.Settings.Pop.Request.GetQuery(fields: fields))
    }

    public func replace(
        fields: String? = nil,
        accessWindow: GoogleGmailContracts.API.Users.Settings.Pop.Request.Replace.AccessWindow? = nil,
        disposition: GoogleGmailContracts.API.Users.Settings.Pop.Request.Replace.Disposition? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.PopSettings {
        try await self.contract.users.settings.pop.replace(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Settings.Pop.Request.ReplaceQuery(fields: fields),
            GoogleGmailContracts.API.Users.Settings.Pop.Request.Replace(accessWindow: accessWindow, disposition: disposition)
        )
    }
}
