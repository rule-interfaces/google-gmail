public import Google_Gmail_Types

extension Google.Gmail.Path.User.Drafts {
    public struct Send: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Drafts {
    public var send: Google.Gmail.Path.User.Drafts.Send { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Drafts.Send {
    public func create(fields: String? = nil, id: String? = nil, message: Google.Gmail.Message? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.Message {
        try await self.contract.users.drafts.send.create(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Drafts.Send.Request.CreateQuery(fields: fields),
            GoogleGmailContracts.API.Users.Drafts.Send.Request.Create(id: id, message: message)
        )
    }
}
