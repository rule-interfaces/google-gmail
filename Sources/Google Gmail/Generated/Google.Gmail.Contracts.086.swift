public import Google_Gmail_Types

extension Google.Gmail.Path.User.Settings {
    public struct Cse: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Settings {
    public var cse: Google.Gmail.Path.User.Settings.Cse { .init(contract: contract, userId: userId) }
}
