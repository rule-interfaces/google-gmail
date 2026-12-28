public import Google_Gmail_Types

extension Google.Gmail.Path.User.Settings.Cse {
    public struct Keypairs: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Settings.Cse {
    public var keypairs: Google.Gmail.Path.User.Settings.Cse.Keypairs { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Settings.Cse.Keypairs {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.ListCseKeyPairsResponse {
        try await self.contract.users.settings.cse.keypairs.list(userId: self.userId, GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.ListQuery(pageSize: pageSize, pageToken: pageToken))
    }

    public func create(
        _ query: GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.CreateQuery,
        _ request: GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.Create
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.CseKeyPair {
        try await self.contract.users.settings.cse.keypairs.create(userId: self.userId, query, request)
    }
}
