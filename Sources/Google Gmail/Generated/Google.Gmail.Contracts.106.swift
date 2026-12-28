public import Google_Gmail_Types

extension Google.Gmail.Path.User.Message {
    public struct Attachments: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
        package let id: String
    }
}

extension Google.Gmail.Path.User.Message {
    public var attachments: Google.Gmail.Path.User.Message.Attachments { .init(contract: contract, userId: userId, id: id) }
}
