public import Google_Gmail_Types

extension Google.Gmail.Path {
    public struct Users: Sendable {
        package let contract: GoogleGmailContracts.API
    }
}

extension Google.Gmail.Path {
    public var users: Google.Gmail.Path.Users { .init(contract: contract) }
}
