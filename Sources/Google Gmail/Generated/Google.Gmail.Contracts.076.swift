public import Google_Gmail_Types
public import HTTP
public import HTTP_Router_Reply

extension Google.Gmail.Path.User.Messages {
    public struct Resumable: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Messages {
    public var resumable: Google.Gmail.Path.User.Messages.Resumable { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Messages.Resumable {
    public func create(
        _ query: GoogleGmailContracts.API.Users.Messages.Resumable.Request.CreateQuery,
        _ headers: GoogleGmailContracts.API.Users.Messages.Resumable.Request.CreateHeaders,
        _ request: GoogleGmailContracts.API.Users.Messages.Resumable.Request.Create
    ) async throws(Google.Gmail.Failure) {
        _ = try await self.contract.users.messages.resumable.create(userId: self.userId, query, headers, request)
    }

    public func createReply(
        _ query: GoogleGmailContracts.API.Users.Messages.Resumable.Request.CreateQuery,
        _ headers: GoogleGmailContracts.API.Users.Messages.Resumable.Request.CreateHeaders,
        _ request: GoogleGmailContracts.API.Users.Messages.Resumable.Request.Create
    ) async throws(Google.Gmail.Failure) -> HTTP.Reply.Message<GoogleGmailContracts.API.Users.Messages.Resumable.Reply.CreateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.users.messages.resumable.create(userId: self.userId, query, headers, request)
    }
}
