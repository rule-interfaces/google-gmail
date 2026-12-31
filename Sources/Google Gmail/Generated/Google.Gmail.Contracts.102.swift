public import Google_Gmail_Types

extension Google.Gmail.Path.User {
    public struct Draft: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
        package let id: String
    }
}

extension Google.Gmail.Path.User {
    public func draft(_ id: String) -> Google.Gmail.Path.User.Draft { .init(contract: contract, userId: userId, id: id) }
}

extension Google.Gmail.Path.User.Draft {
    public func get(format: GoogleGmailContracts.API.Users.Drafts.Request.GetQuery.Format? = nil, fields: String? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.Draft {
        try await self.contract.users.drafts.get(userId: self.userId, id: self.id, GoogleGmailContracts.API.Users.Drafts.Request.GetQuery(format: format, fields: fields))
    }

    public func replace(fields: String? = nil, id: String? = nil, message: Google.Gmail.Message? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.Draft {
        try await self.contract.users.drafts.replace(
            userId: self.userId,
            id: self.id,
            GoogleGmailContracts.API.Users.Drafts.Request.ReplaceQuery(fields: fields),
            GoogleGmailContracts.API.Users.Drafts.Request.Replace(id: id, message: message)
        )
    }

    public func delete() async throws(Google.Gmail.Failure) { try await self.contract.users.drafts.delete(userId: self.userId, id: self.id) }
}
