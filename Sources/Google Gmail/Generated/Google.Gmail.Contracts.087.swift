public import Google_Gmail_Types

extension Google.Gmail.Path.User.Settings.Cse {
    public struct Identities: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Settings.Cse {
    public var identities: Google.Gmail.Path.User.Settings.Cse.Identities { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Settings.Cse.Identities {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.ListCseIdentitiesResponse {
        try await self.contract.users.settings.cse.identities.list(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Settings.Cse.Identities.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        emailAddress: String? = nil,
        primaryKeyPairId: String? = nil,
        signAndEncryptKeyPairs: Google.Gmail.SignAndEncryptKeyPairs? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.CseIdentity {
        try await self.contract.users.settings.cse.identities.create(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Settings.Cse.Identities.Request.CreateQuery(fields: fields),
            GoogleGmailContracts.API.Users.Settings.Cse.Identities.Request.Create(emailAddress: emailAddress, primaryKeyPairId: primaryKeyPairId, signAndEncryptKeyPairs: signAndEncryptKeyPairs)
        )
    }
}
