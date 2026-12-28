public import Google_Gmail_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import IETF_RFC_3986

extension Google.Gmail.Path.Resumable.Users.Drafts {
    public struct Update: Sendable {
        package let contract: GoogleGmailContracts.API
    }
}

extension Google.Gmail.Path.Resumable.Users.Drafts {
    public var update: Google.Gmail.Path.Resumable.Users.Drafts.Update { .init(contract: contract) }
}

extension Google.Gmail.Path.Resumable.Users.Drafts.Update {
    public func send(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleGmailContracts.API.Resumable.Users.Drafts.Update.Request.SendHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Google.Gmail.Failure) -> GoogleGmailContracts.API.Resumable.Users.Drafts.Update.Reply.SendReply {
        try await self.contract.resumable.users.drafts.update.send(url: url, headers, request).body
    }

    public func sendReply(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleGmailContracts.API.Resumable.Users.Drafts.Update.Request.SendHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Google.Gmail.Failure)
        -> HTTP.Reply.Message<GoogleGmailContracts.API.Resumable.Users.Drafts.Update.Reply.SendHeaders, GoogleGmailContracts.API.Resumable.Users.Drafts.Update.Reply.SendReply>
    {
        try await self.contract.resumable.users.drafts.update.send(url: url, headers, request)
    }
}
