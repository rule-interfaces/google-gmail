public import Google_Gmail_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import IETF_RFC_3986

extension Google.Gmail.Path.Resumable.Users.Drafts {
    public struct Send: Sendable {
        package let contract: GoogleGmailContracts.API
    }
}

extension Google.Gmail.Path.Resumable.Users.Drafts {
    public var send: Google.Gmail.Path.Resumable.Users.Drafts.Send { .init(contract: contract) }
}

extension Google.Gmail.Path.Resumable.Users.Drafts.Send {
    public func send(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleGmailContracts.API.Resumable.Users.Drafts.Send.Request.SendHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Google.Gmail.Failure) -> GoogleGmailContracts.API.Resumable.Users.Drafts.Send.Reply.SendReply {
        try await self.contract.resumable.users.drafts.send.send(url: url, headers, request).body
    }

    public func sendReply(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleGmailContracts.API.Resumable.Users.Drafts.Send.Request.SendHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Google.Gmail.Failure)
        -> HTTP.Reply.Message<GoogleGmailContracts.API.Resumable.Users.Drafts.Send.Reply.SendHeaders, GoogleGmailContracts.API.Resumable.Users.Drafts.Send.Reply.SendReply>
    {
        try await self.contract.resumable.users.drafts.send.send(url: url, headers, request)
    }
}
