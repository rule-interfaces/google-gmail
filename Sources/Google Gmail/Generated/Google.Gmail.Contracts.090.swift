public import Google_Gmail_Types
public import JSON

extension Google.Gmail.Path.User.Settings.Cse {
    public struct Keypair: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
        package let keyPairId: String
    }
}

extension Google.Gmail.Path.User.Settings.Cse {
    public func keypair(_ keyPairId: String) -> Google.Gmail.Path.User.Settings.Cse.Keypair { .init(contract: contract, userId: userId, keyPairId: keyPairId) }
}

extension Google.Gmail.Path.User.Settings.Cse.Keypair {
    public func disable(_ query: GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.DisableQuery, _ request: JSON) async throws(Google.Gmail.Failure) -> Google.Gmail.CseKeyPair {
        try await self.contract.users.settings.cse.keypairs.disable(userId: self.userId, keyPairId: self.keyPairId, query, request)
    }

    public func enable(_ query: GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.EnableQuery, _ request: JSON) async throws(Google.Gmail.Failure) -> Google.Gmail.CseKeyPair {
        try await self.contract.users.settings.cse.keypairs.enable(userId: self.userId, keyPairId: self.keyPairId, query, request)
    }

    public func get(fields: String? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.CseKeyPair {
        try await self.contract.users.settings.cse.keypairs.get(userId: self.userId, keyPairId: self.keyPairId, GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.GetQuery(fields: fields))
    }

    public func obliterate(_ request: JSON) async throws(Google.Gmail.Failure) {
        try await self.contract.users.settings.cse.keypairs.obliterate(userId: self.userId, keyPairId: self.keyPairId, request)
    }
}
