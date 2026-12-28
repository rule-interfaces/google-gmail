public import Google_Gmail_Types

extension Google.Gmail.Path {
    public struct Resumable: Sendable {
        package let contract: GoogleGmailContracts.API
    }
}

extension Google.Gmail.Path {
    public var resumable: Google.Gmail.Path.Resumable { .init(contract: contract) }
}
