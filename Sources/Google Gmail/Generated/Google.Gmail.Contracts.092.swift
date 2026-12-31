public import Google_Gmail_Types

extension Google.Gmail.Path.User.Settings {
    public struct Filters: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Settings {
    public var filters: Google.Gmail.Path.User.Settings.Filters { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Settings.Filters {
    public func list(fields: String? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.ListFiltersResponse {
        try await self.contract.users.settings.filters.list(userId: self.userId, GoogleGmailContracts.API.Users.Settings.Filters.Request.ListQuery(fields: fields))
    }

    public func create(
        fields: String? = nil,
        action: Google.Gmail.FilterAction? = nil,
        criteria: Google.Gmail.FilterCriteria? = nil,
        id: String? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.Filter {
        try await self.contract.users.settings.filters.create(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Settings.Filters.Request.CreateQuery(fields: fields),
            GoogleGmailContracts.API.Users.Settings.Filters.Request.Create(action: action, criteria: criteria, id: id)
        )
    }
}
