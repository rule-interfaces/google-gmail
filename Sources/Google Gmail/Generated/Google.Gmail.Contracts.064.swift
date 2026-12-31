public import Google_Gmail_Types
public import HTTP
public import HTTP_Router_Reply

extension Google.Gmail.Path.User.Drafts.Send {
    public struct Resumable: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Drafts.Send {
    public var resumable: Google.Gmail.Path.User.Drafts.Send.Resumable { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Drafts.Send.Resumable {
    public func create(
        fields: String? = nil,
        id: String? = nil,
        message: Google.Gmail.Message? = nil,
        xUploadContentType: String? = nil,
        xUploadContentLength: Int64? = nil
    ) async throws(Google.Gmail.Failure) {
        _ = try await self.contract.users.drafts.send.resumable.create(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Request.CreateQuery(fields: fields),
            GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Request.CreateHeaders(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength),
            GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Request.Create(id: id, message: message)
        )
    }

    public func createReply(
        fields: String? = nil,
        id: String? = nil,
        message: Google.Gmail.Message? = nil,
        xUploadContentType: String? = nil,
        xUploadContentLength: Int64? = nil
    ) async throws(Google.Gmail.Failure) -> HTTP.Reply.Message<GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Reply.CreateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.users.drafts.send.resumable.create(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Request.CreateQuery(fields: fields),
            GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Request.CreateHeaders(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength),
            GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Request.Create(id: id, message: message)
        )
    }
}
