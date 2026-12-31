public import Google_Gmail_Types

extension Google.Gmail.Path.User.Settings.Cse {
    public struct Identity: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
        package let cseEmailAddress: String
    }
}

extension Google.Gmail.Path.User.Settings.Cse {
    public func identity(_ cseEmailAddress: String) -> Google.Gmail.Path.User.Settings.Cse.Identity { .init(contract: contract, userId: userId, cseEmailAddress: cseEmailAddress) }
}

extension Google.Gmail.Path.User.Settings.Cse.Identity {
    public func get(fields: String? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.CseIdentity {
        try await self.contract.users.settings.cse.identities.get(
            userId: self.userId,
            cseEmailAddress: self.cseEmailAddress,
            GoogleGmailContracts.API.Users.Settings.Cse.Identities.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        emailAddress: String? = nil,
        primaryKeyPairId: String? = nil,
        signAndEncryptKeyPairs: Google.Gmail.SignAndEncryptKeyPairs? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.CseIdentity {
        try await self.contract.users.settings.cse.identities.update(
            userId: self.userId,
            cseEmailAddress: self.cseEmailAddress,
            GoogleGmailContracts.API.Users.Settings.Cse.Identities.Request.Update(emailAddress: emailAddress, primaryKeyPairId: primaryKeyPairId, signAndEncryptKeyPairs: signAndEncryptKeyPairs)
        )
    }

    public func delete() async throws(Google.Gmail.Failure) { try await self.contract.users.settings.cse.identities.delete(userId: self.userId, cseEmailAddress: self.cseEmailAddress) }
}
