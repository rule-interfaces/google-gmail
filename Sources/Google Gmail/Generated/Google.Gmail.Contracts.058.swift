public import Google_Gmail_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import IETF_RFC_3986

extension Google.Gmail.Path.Resumable.Users.Messages {
    public struct Send: Sendable {
        package let contract: GoogleGmailContracts.API
    }
}

extension Google.Gmail.Path.Resumable.Users.Messages {
    public var send: Google.Gmail.Path.Resumable.Users.Messages.Send { .init(contract: contract) }
}

extension Google.Gmail.Path.Resumable.Users.Messages.Send {
    public func callAsFunction(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleGmailContracts.API.Resumable.Users.Messages.Send.RequestValues.CallAsFunctionHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Google.Gmail.Failure) -> GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.CallAsFunctionReply {
        try await self.contract.resumable.users.messages.send(url: url, headers, request).body
    }

    public func send(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleGmailContracts.API.Resumable.Users.Messages.Send.RequestValues.SendHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Google.Gmail.Failure) -> GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.SendReply {
        try await self.contract.resumable.users.messages.send.send(url: url, headers, request).body
    }

    public func reply(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleGmailContracts.API.Resumable.Users.Messages.Send.RequestValues.CallAsFunctionHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Google.Gmail.Failure)
        -> HTTP.Reply.Message<GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.CallAsFunctionHeaders, GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.CallAsFunctionReply>
    {
        try await self.contract.resumable.users.messages.send(url: url, headers, request)
    }

    public func sendReply(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleGmailContracts.API.Resumable.Users.Messages.Send.RequestValues.SendHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Google.Gmail.Failure)
        -> HTTP.Reply.Message<GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.SendHeaders, GoogleGmailContracts.API.Resumable.Users.Messages.Send.Reply.SendReply>
    {
        try await self.contract.resumable.users.messages.send.send(url: url, headers, request)
    }
}
