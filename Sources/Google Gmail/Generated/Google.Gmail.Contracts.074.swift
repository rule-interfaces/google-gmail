public import Google_Gmail_Types

extension Google.Gmail.Path.User.Messages {
    public struct BatchDelete: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Messages {
    public var batchDelete: Google.Gmail.Path.User.Messages.BatchDelete { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Messages.BatchDelete {
    public func create(ids: [String]? = nil) async throws(Google.Gmail.Failure) {
        try await self.contract.users.messages.batchDelete.create(userId: self.userId, GoogleGmailContracts.API.Users.Messages.BatchDelete.Request.Create(ids: ids))
    }
}
