public import Google_Gmail_Types
public import HTTP
public import HTTP_Router_Reply

extension Google.Gmail.Path.User.Drafts {
    public struct Resumable: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Drafts {
    public var resumable: Google.Gmail.Path.User.Drafts.Resumable { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Drafts.Resumable {
    public func create(
        _ headers: GoogleGmailContracts.API.Users.Drafts.Resumable.Request.CreateHeaders,
        _ request: GoogleGmailContracts.API.Users.Drafts.Resumable.Request.Create
    ) async throws(Google.Gmail.Failure) {
        _ = try await self.contract.users.drafts.resumable.create(userId: self.userId, headers, request)
    }

    public func createReply(
        _ headers: GoogleGmailContracts.API.Users.Drafts.Resumable.Request.CreateHeaders,
        _ request: GoogleGmailContracts.API.Users.Drafts.Resumable.Request.Create
    ) async throws(Google.Gmail.Failure) -> HTTP.Reply.Message<GoogleGmailContracts.API.Users.Drafts.Resumable.Reply.CreateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.users.drafts.resumable.create(userId: self.userId, headers, request)
    }
}
