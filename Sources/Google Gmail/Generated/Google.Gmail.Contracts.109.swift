public import Google_Gmail_Types

extension Google.Gmail.Path.User {
    public struct Thread: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
        package let id: String
    }
}

extension Google.Gmail.Path.User {
    public func thread(_ id: String) -> Google.Gmail.Path.User.Thread { .init(contract: contract, userId: userId, id: id) }
}

extension Google.Gmail.Path.User.Thread {
    public func get(format: GoogleGmailContracts.API.Users.Threads.Request.GetQuery.Format? = nil, metadataHeaders: [String]? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.Thread {
        try await self.contract.users.threads.get(userId: self.userId, id: self.id, GoogleGmailContracts.API.Users.Threads.Request.GetQuery(format: format, metadataHeaders: metadataHeaders))
    }

    public func delete() async throws(Google.Gmail.Failure) { try await self.contract.users.threads.delete(userId: self.userId, id: self.id) }

    public func modify(addLabelIds: [String]? = nil, removeLabelIds: [String]? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.Thread {
        try await self.contract.users.threads.modify(userId: self.userId, id: self.id, GoogleGmailContracts.API.Users.Threads.Request.Modify(addLabelIds: addLabelIds, removeLabelIds: removeLabelIds))
    }

    public func trash() async throws(Google.Gmail.Failure) -> Google.Gmail.Thread { try await self.contract.users.threads.trash(userId: self.userId, id: self.id) }

    public func untrash() async throws(Google.Gmail.Failure) -> Google.Gmail.Thread { try await self.contract.users.threads.untrash(userId: self.userId, id: self.id) }
}
