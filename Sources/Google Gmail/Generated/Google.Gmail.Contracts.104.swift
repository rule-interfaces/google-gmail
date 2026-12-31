public import Google_Gmail_Types
public import HTTP
public import HTTP_Router_Reply

extension Google.Gmail.Path.User.Draft {
    public struct Resumable: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
        package let id: String
    }
}

extension Google.Gmail.Path.User.Draft {
    public var resumable: Google.Gmail.Path.User.Draft.Resumable { .init(contract: contract, userId: userId, id: id) }
}

extension Google.Gmail.Path.User.Draft.Resumable {
    public func replace(
        fields: String? = nil,
        id: String? = nil,
        message: Google.Gmail.Message? = nil,
        xUploadContentType: String? = nil,
        xUploadContentLength: Int64? = nil
    ) async throws(Google.Gmail.Failure) {
        _ = try await self.contract.users.drafts.resumable.replace(
            userId: self.userId,
            id: self.id,
            GoogleGmailContracts.API.Users.Drafts.Resumable.Request.ReplaceQuery(fields: fields),
            GoogleGmailContracts.API.Users.Drafts.Resumable.Request.ReplaceHeaders(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength),
            GoogleGmailContracts.API.Users.Drafts.Resumable.Request.Replace(id: id, message: message)
        )
    }

    public func replaceReply(
        fields: String? = nil,
        id: String? = nil,
        message: Google.Gmail.Message? = nil,
        xUploadContentType: String? = nil,
        xUploadContentLength: Int64? = nil
    ) async throws(Google.Gmail.Failure) -> HTTP.Reply.Message<GoogleGmailContracts.API.Users.Drafts.Resumable.Reply.ReplaceHeaders, HTTP.Reply.Nothing> {
        try await self.contract.users.drafts.resumable.replace(
            userId: self.userId,
            id: self.id,
            GoogleGmailContracts.API.Users.Drafts.Resumable.Request.ReplaceQuery(fields: fields),
            GoogleGmailContracts.API.Users.Drafts.Resumable.Request.ReplaceHeaders(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength),
            GoogleGmailContracts.API.Users.Drafts.Resumable.Request.Replace(id: id, message: message)
        )
    }
}
