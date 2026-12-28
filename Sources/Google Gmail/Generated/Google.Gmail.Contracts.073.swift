public import Google_Gmail_Types
public import HTTP
public import HTTP_Router_Reply

extension Google.Gmail.Path.User.Messages.Send {
    public struct Resumable: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Messages.Send {
    public var resumable: Google.Gmail.Path.User.Messages.Send.Resumable { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Messages.Send.Resumable {
    public func create(
        _ headers: GoogleGmailContracts.API.Users.Messages.Send.Resumable.Request.CreateHeaders,
        _ request: GoogleGmailContracts.API.Users.Messages.Send.Resumable.Request.Create
    ) async throws(Google.Gmail.Failure) {
        _ = try await self.contract.users.messages.send.resumable.create(userId: self.userId, headers, request)
    }

    public func createReply(
        _ headers: GoogleGmailContracts.API.Users.Messages.Send.Resumable.Request.CreateHeaders,
        _ request: GoogleGmailContracts.API.Users.Messages.Send.Resumable.Request.Create
    ) async throws(Google.Gmail.Failure) -> HTTP.Reply.Message<GoogleGmailContracts.API.Users.Messages.Send.Resumable.Reply.CreateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.users.messages.send.resumable.create(userId: self.userId, headers, request)
    }
}
