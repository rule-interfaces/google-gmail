public import Google_Gmail_Types

extension Google.Gmail.Path.User {
    public struct Drafts: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User {
    public var drafts: Google.Gmail.Path.User.Drafts { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Drafts {
    public func list(
        includeSpamTrash: Bool? = nil,
        maxResults: UInt32? = nil,
        pageToken: String? = nil,
        q: String? = nil,
        fields: String? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.ListDraftsResponse {
        try await self.contract.users.drafts.list(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Drafts.Request.ListQuery(includeSpamTrash: includeSpamTrash, maxResults: maxResults, pageToken: pageToken, q: q, fields: fields)
        )
    }

    public func create(fields: String? = nil, id: String? = nil, message: Google.Gmail.Message? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.Draft {
        try await self.contract.users.drafts.create(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Drafts.Request.CreateQuery(fields: fields),
            GoogleGmailContracts.API.Users.Drafts.Request.Create(id: id, message: message)
        )
    }
}
