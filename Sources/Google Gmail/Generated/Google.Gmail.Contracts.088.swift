public import Coder
public import Google_Gmail_Types
public import IETF_RFC_3339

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
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.ListCseKeyPairsResponse {
        try await self.contract.users.settings.cse.keypairs.list(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        chainValidation: GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.CreateQuery.ChainValidation? = nil,
        fields: String? = nil,
        disableTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        enablementState: GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.Create.EnablementState? = nil,
        keyPairId: String? = nil,
        pem: String? = nil,
        pkcs7: String? = nil,
        privateKeyMetadata: [Google.Gmail.CsePrivateKeyMetadata]? = nil,
        subjectEmailAddresses: [String]? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.CseKeyPair {
        try await self.contract.users.settings.cse.keypairs.create(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.CreateQuery(chainValidation: chainValidation, fields: fields),
            GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Request.Create(
                disableTime: disableTime,
                enablementState: enablementState,
                keyPairId: keyPairId,
                pem: pem,
                pkcs7: pkcs7,
                privateKeyMetadata: privateKeyMetadata,
                subjectEmailAddresses: subjectEmailAddresses
            )
        )
    }
}
