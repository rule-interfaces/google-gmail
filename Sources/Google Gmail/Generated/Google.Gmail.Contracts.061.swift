public import Google_Gmail_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Google.Gmail.Path.User.Drafts {
    public struct Upload: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Drafts {
    public var upload: Google.Gmail.Path.User.Drafts.Upload { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Drafts.Upload {
    public func multipart(
        _ query: GoogleGmailContracts.API.Users.Drafts.Upload.Request.MultipartUserIdQuery,
        _ request: HTTP.Body.Multipart.Related<Google.Gmail.Draft>
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.Draft {
        try await self.contract.users.drafts.upload.multipart(userId: self.userId, query, request)
    }

    public func create(_ query: GoogleGmailContracts.API.Users.Drafts.Upload.Request.CreateQuery, _ request: HTTP.Body.Media) async throws(Google.Gmail.Failure) -> Google.Gmail.Draft {
        try await self.contract.users.drafts.upload.create(userId: self.userId, query, request)
    }
}
