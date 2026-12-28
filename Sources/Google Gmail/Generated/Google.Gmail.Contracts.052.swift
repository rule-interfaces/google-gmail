public import Google_Gmail_Types

extension Google.Gmail.Path.Resumable.Users {
    public struct Drafts: Sendable {
        package let contract: GoogleGmailContracts.API
    }
}

extension Google.Gmail.Path.Resumable.Users {
    public var drafts: Google.Gmail.Path.Resumable.Users.Drafts { .init(contract: contract) }
}
