public import Google_Gmail_Types

extension Google.Gmail.Path.User.Messages {
    public struct Import: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Messages {
    public var `import`: Google.Gmail.Path.User.Messages.Import { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Messages.Import {
    public func create(
        _ query: GoogleGmailContracts.API.Users.Messages.Import.Request.CreateQuery,
        _ request: GoogleGmailContracts.API.Users.Messages.Import.Request.Create
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.Message {
        try await self.contract.users.messages.`import`.create(userId: self.userId, query, request)
    }
}
