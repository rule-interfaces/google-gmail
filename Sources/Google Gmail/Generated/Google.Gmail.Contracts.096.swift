public import Google_Gmail_Types

extension Google.Gmail.Path.User.Settings {
    public struct Filter: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
        package let id: String
    }
}

extension Google.Gmail.Path.User.Settings {
    public func filter(_ id: String) -> Google.Gmail.Path.User.Settings.Filter { .init(contract: contract, userId: userId, id: id) }
}

extension Google.Gmail.Path.User.Settings.Filter {
    public func get(fields: String? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.Filter {
        try await self.contract.users.settings.filters.get(userId: self.userId, id: self.id, GoogleGmailContracts.API.Users.Settings.Filters.Request.GetQuery(fields: fields))
    }

    public func delete() async throws(Google.Gmail.Failure) { try await self.contract.users.settings.filters.delete(userId: self.userId, id: self.id) }
}
