public import Google_Gmail_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Google.Gmail.Path.User.Draft {
    public struct Upload: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
        package let id: String
    }
}

extension Google.Gmail.Path.User.Draft {
    public var upload: Google.Gmail.Path.User.Draft.Upload { .init(contract: contract, userId: userId, id: id) }
}

extension Google.Gmail.Path.User.Draft.Upload {
    public func multipart(
        _ query: GoogleGmailContracts.API.Users.Drafts.Upload.Request.MultipartUserIdIdQuery,
        _ request: HTTP.Body.Multipart.Related<Google.Gmail.Draft>
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.Draft {
        try await self.contract.users.drafts.upload.multipart(userId: self.userId, id: self.id, query, request)
    }

    public func replace(_ query: GoogleGmailContracts.API.Users.Drafts.Upload.Request.ReplaceQuery, _ request: HTTP.Body.Media) async throws(Google.Gmail.Failure) -> Google.Gmail.Draft {
        try await self.contract.users.drafts.upload.replace(userId: self.userId, id: self.id, query, request)
    }
}
