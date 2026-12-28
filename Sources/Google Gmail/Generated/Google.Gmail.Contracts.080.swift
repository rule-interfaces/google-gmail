public import Google_Gmail_Types

extension Google.Gmail.Path.User {
    public struct Settings: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User {
    public var settings: Google.Gmail.Path.User.Settings { .init(contract: contract, userId: userId) }
}
