public import Google_Gmail_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Google.Gmail.Path.User.Drafts.Send {
    public struct Upload: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Drafts.Send {
    public var upload: Google.Gmail.Path.User.Drafts.Send.Upload { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Drafts.Send.Upload {
    public func multipart(
        _ query: GoogleGmailContracts.API.Users.Drafts.Send.Upload.Request.MultipartQuery,
        _ request: HTTP.Body.Multipart.Related<Google.Gmail.Draft>
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.Message {
        try await self.contract.users.drafts.send.upload.multipart(userId: self.userId, query, request)
    }

    public func create(_ query: GoogleGmailContracts.API.Users.Drafts.Send.Upload.Request.CreateQuery, _ request: HTTP.Body.Media) async throws(Google.Gmail.Failure) -> Google.Gmail.Message {
        try await self.contract.users.drafts.send.upload.create(userId: self.userId, query, request)
    }
}
