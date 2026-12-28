public import Google_Gmail_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import IETF_RFC_3986

extension Google.Gmail.Path.Resumable.Users.Messages {
    public struct Import: Sendable {
        package let contract: GoogleGmailContracts.API
    }
}

extension Google.Gmail.Path.Resumable.Users.Messages {
    public var `import`: Google.Gmail.Path.Resumable.Users.Messages.Import { .init(contract: contract) }
}

extension Google.Gmail.Path.Resumable.Users.Messages.Import {
    public func send(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleGmailContracts.API.Resumable.Users.Messages.Import.Request.SendHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Google.Gmail.Failure) -> GoogleGmailContracts.API.Resumable.Users.Messages.Import.Reply.SendReply {
        try await self.contract.resumable.users.messages.`import`.send(url: url, headers, request).body
    }

    public func sendReply(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleGmailContracts.API.Resumable.Users.Messages.Import.Request.SendHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Google.Gmail.Failure)
        -> HTTP.Reply.Message<GoogleGmailContracts.API.Resumable.Users.Messages.Import.Reply.SendHeaders, GoogleGmailContracts.API.Resumable.Users.Messages.Import.Reply.SendReply>
    {
        try await self.contract.resumable.users.messages.`import`.send(url: url, headers, request)
    }
}
