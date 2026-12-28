public import Google_Gmail_Types

extension Google.Gmail.Path.Resumable.Users {
    public struct Messages: Sendable {
        package let contract: GoogleGmailContracts.API
    }
}

extension Google.Gmail.Path.Resumable.Users {
    public var messages: Google.Gmail.Path.Resumable.Users.Messages { .init(contract: contract) }
}
