public import Google_Gmail_Types

extension Google.Gmail.Path.User.Settings {
    public struct SendAs: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Settings {
    public var sendAs: Google.Gmail.Path.User.Settings.SendAs { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Settings.SendAs {
    public func list(fields: String? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.ListSendAsResponse {
        try await self.contract.users.settings.sendAs.list(userId: self.userId, GoogleGmailContracts.API.Users.Settings.SendAs.Request.ListQuery(fields: fields))
    }

    public func create(
        fields: String? = nil,
        displayName: String? = nil,
        isDefault: Bool? = nil,
        isPrimary: Bool? = nil,
        replyToAddress: String? = nil,
        sendAsEmail: String? = nil,
        signature: String? = nil,
        smtpMsa: Google.Gmail.SmtpMsa? = nil,
        treatAsAlias: Bool? = nil,
        verificationStatus: GoogleGmailContracts.API.Users.Settings.SendAs.Request.Create.VerificationStatus? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.SendAs {
        try await self.contract.users.settings.sendAs.create(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Settings.SendAs.Request.CreateQuery(fields: fields),
            GoogleGmailContracts.API.Users.Settings.SendAs.Request.Create(
                displayName: displayName,
                isDefault: isDefault,
                isPrimary: isPrimary,
                replyToAddress: replyToAddress,
                sendAsEmail: sendAsEmail,
                signature: signature,
                smtpMsa: smtpMsa,
                treatAsAlias: treatAsAlias,
                verificationStatus: verificationStatus
            )
        )
    }
}
