public import Google_Gmail_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Google.Gmail.Path.User.Messages.Import {
    public struct Upload: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Messages.Import {
    public var upload: Google.Gmail.Path.User.Messages.Import.Upload { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Messages.Import.Upload {
    public func multipart(
        _ query: GoogleGmailContracts.API.Users.Messages.Import.Upload.Request.MultipartQuery,
        _ request: HTTP.Body.Multipart.Related<Google.Gmail.Message>
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.Message {
        try await self.contract.users.messages.`import`.upload.multipart(userId: self.userId, query, request)
    }

    public func create(_ query: GoogleGmailContracts.API.Users.Messages.Import.Upload.Request.CreateQuery, _ request: HTTP.Body.Media) async throws(Google.Gmail.Failure) -> Google.Gmail.Message {
        try await self.contract.users.messages.`import`.upload.create(userId: self.userId, query, request)
    }
}
