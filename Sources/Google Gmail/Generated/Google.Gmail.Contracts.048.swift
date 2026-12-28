public import Google_Gmail_Types

extension Google.Gmail {
    public struct Path: Sendable {
        package let contract: GoogleGmailContracts.API

        public init(_ api: GoogleGmailContracts.API) { contract = api }
    }
}
