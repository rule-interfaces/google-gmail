public import Coder
public import Google_Gmail_Types
public import IETF_RFC_4648

extension Google.Gmail.Path.User.Settings.Alias {
    public struct SmimeInfo: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
        package let sendAsEmail: String
    }
}

extension Google.Gmail.Path.User.Settings.Alias {
    public var smimeInfo: Google.Gmail.Path.User.Settings.Alias.SmimeInfo { .init(contract: contract, userId: userId, sendAsEmail: sendAsEmail) }
}

extension Google.Gmail.Path.User.Settings.Alias.SmimeInfo {
    public func list(fields: String? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.ListSmimeInfoResponse {
        try await self.contract.users.settings.sendAs.smimeInfo.list(
            userId: self.userId,
            sendAsEmail: self.sendAsEmail,
            GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.Request.ListQuery(fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        encryptedKeyPassword: String? = nil,
        expiration: Coder::Coder.Text<Int64>? = nil,
        id: String? = nil,
        isDefault: Bool? = nil,
        issuerCn: String? = nil,
        pem: String? = nil,
        pkcs12: IETF.RFC.`4648`.Base64.Bytes? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.SmimeInfo {
        try await self.contract.users.settings.sendAs.smimeInfo.create(
            userId: self.userId,
            sendAsEmail: self.sendAsEmail,
            GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.Request.CreateQuery(fields: fields),
            GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.Request.Create(
                encryptedKeyPassword: encryptedKeyPassword,
                expiration: expiration,
                id: id,
                isDefault: isDefault,
                issuerCn: issuerCn,
                pem: pem,
                pkcs12: pkcs12
            )
        )
    }
}
