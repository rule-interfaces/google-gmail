public import Google_Gmail_Types

extension Google.Gmail.Path.User {
    public struct Messages: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User {
    public var messages: Google.Gmail.Path.User.Messages { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Messages {
    public func list(
        includeSpamTrash: Bool? = nil,
        labelIds: [String]? = nil,
        maxResults: UInt32? = nil,
        pageToken: String? = nil,
        q: String? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.ListMessagesResponse {
        try await self.contract.users.messages.list(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Messages.Request.ListQuery(includeSpamTrash: includeSpamTrash, labelIds: labelIds, maxResults: maxResults, pageToken: pageToken, q: q)
        )
    }

    public func create(
        _ query: GoogleGmailContracts.API.Users.Messages.Request.CreateQuery,
        _ request: GoogleGmailContracts.API.Users.Messages.Request.Create
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.Message {
        try await self.contract.users.messages.create(userId: self.userId, query, request)
    }
}
