public import Google_Gmail_Types

extension Google.Gmail.Path.User.Message {
    public struct Attachment: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
        package let id: String
        package let attachmentId: String
    }
}

extension Google.Gmail.Path.User.Message {
    public func attachment(_ attachmentId: String) -> Google.Gmail.Path.User.Message.Attachment { .init(contract: contract, userId: userId, id: id, attachmentId: attachmentId) }
}

extension Google.Gmail.Path.User.Message.Attachment {
    public func get() async throws(Google.Gmail.Failure) -> Google.Gmail.MessagePartBody {
        try await self.contract.users.messages.attachments.get(userId: self.userId, id: self.id, attachmentId: self.attachmentId)
    }
}
