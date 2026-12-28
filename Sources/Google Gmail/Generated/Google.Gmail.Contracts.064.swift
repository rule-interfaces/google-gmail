public import Google_Gmail_Types
public import HTTP
public import HTTP_Router_Reply

extension Google.Gmail.Path.User.Drafts.Send {
    public struct Resumable: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Drafts.Send {
    public var resumable: Google.Gmail.Path.User.Drafts.Send.Resumable { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Drafts.Send.Resumable {
    public func create(
        _ headers: GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Request.CreateHeaders,
        _ request: GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Request.Create
    ) async throws(Google.Gmail.Failure) {
        _ = try await self.contract.users.drafts.send.resumable.create(userId: self.userId, headers, request)
    }

    public func createReply(
        _ headers: GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Request.CreateHeaders,
        _ request: GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Request.Create
    ) async throws(Google.Gmail.Failure) -> HTTP.Reply.Message<GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Reply.CreateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.users.drafts.send.resumable.create(userId: self.userId, headers, request)
    }
}
