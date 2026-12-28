public import Google_Gmail_Types
public import HTTP
public import HTTP_Router_Reply

extension Google.Gmail.Path.User.Messages.Import {
    public struct Resumable: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Messages.Import {
    public var resumable: Google.Gmail.Path.User.Messages.Import.Resumable { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Messages.Import.Resumable {
    public func create(
        _ query: GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.CreateQuery,
        _ headers: GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.CreateHeaders,
        _ request: GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.Create
    ) async throws(Google.Gmail.Failure) {
        _ = try await self.contract.users.messages.`import`.resumable.create(userId: self.userId, query, headers, request)
    }

    public func createReply(
        _ query: GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.CreateQuery,
        _ headers: GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.CreateHeaders,
        _ request: GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.Create
    ) async throws(Google.Gmail.Failure) -> HTTP.Reply.Message<GoogleGmailContracts.API.Users.Messages.Import.Resumable.Reply.CreateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.users.messages.`import`.resumable.create(userId: self.userId, query, headers, request)
    }
}
