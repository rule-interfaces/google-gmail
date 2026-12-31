public import Google_Gmail_Types

extension Google.Gmail.Path.User {
    public struct Threads: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User {
    public var threads: Google.Gmail.Path.User.Threads { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Threads {
    public func list(
        includeSpamTrash: Bool? = nil,
        labelIds: [String]? = nil,
        maxResults: UInt32? = nil,
        pageToken: String? = nil,
        q: String? = nil,
        fields: String? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.ListThreadsResponse {
        try await self.contract.users.threads.list(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Threads.Request.ListQuery(includeSpamTrash: includeSpamTrash, labelIds: labelIds, maxResults: maxResults, pageToken: pageToken, q: q, fields: fields)
        )
    }
}
