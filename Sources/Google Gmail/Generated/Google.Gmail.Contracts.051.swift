public import Google_Gmail_Types

extension Google.Gmail.Path.Resumable {
    public struct Users: Sendable {
        package let contract: GoogleGmailContracts.API
    }
}

extension Google.Gmail.Path.Resumable {
    public var users: Google.Gmail.Path.Resumable.Users { .init(contract: contract) }
}
