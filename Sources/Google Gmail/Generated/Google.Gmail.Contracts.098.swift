public import Google_Gmail_Types

extension Google.Gmail.Path.User.Settings {
    public struct Alias: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
        package let sendAsEmail: String
    }
}

extension Google.Gmail.Path.User.Settings {
    public func alias(_ sendAsEmail: String) -> Google.Gmail.Path.User.Settings.Alias { .init(contract: contract, userId: userId, sendAsEmail: sendAsEmail) }
}

extension Google.Gmail.Path.User.Settings.Alias {
    public func get(fields: String? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.SendAs {
        try await self.contract.users.settings.sendAs.get(userId: self.userId, sendAsEmail: self.sendAsEmail, GoogleGmailContracts.API.Users.Settings.SendAs.Request.GetQuery(fields: fields))
    }

    public func replace(
        fields: String? = nil,
        displayName: String? = nil,
        isDefault: Bool? = nil,
        isPrimary: Bool? = nil,
        replyToAddress: String? = nil,
        sendAsEmail: String? = nil,
        signature: String? = nil,
        smtpMsa: Google.Gmail.SmtpMsa? = nil,
        treatAsAlias: Bool? = nil,
        verificationStatus: GoogleGmailContracts.API.Users.Settings.SendAs.Request.Replace.VerificationStatus? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.SendAs {
        try await self.contract.users.settings.sendAs.replace(
            userId: self.userId,
            sendAsEmail: self.sendAsEmail,
            GoogleGmailContracts.API.Users.Settings.SendAs.Request.ReplaceQuery(fields: fields),
            GoogleGmailContracts.API.Users.Settings.SendAs.Request.Replace(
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

    public func update(
        fields: String? = nil,
        displayName: String? = nil,
        isDefault: Bool? = nil,
        isPrimary: Bool? = nil,
        replyToAddress: String? = nil,
        sendAsEmail: String? = nil,
        signature: String? = nil,
        smtpMsa: Google.Gmail.SmtpMsa? = nil,
        treatAsAlias: Bool? = nil,
        verificationStatus: GoogleGmailContracts.API.Users.Settings.SendAs.Request.Update.VerificationStatus? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.SendAs {
        try await self.contract.users.settings.sendAs.update(
            userId: self.userId,
            sendAsEmail: self.sendAsEmail,
            GoogleGmailContracts.API.Users.Settings.SendAs.Request.UpdateQuery(fields: fields),
            GoogleGmailContracts.API.Users.Settings.SendAs.Request.Update(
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

    public func delete() async throws(Google.Gmail.Failure) { try await self.contract.users.settings.sendAs.delete(userId: self.userId, sendAsEmail: self.sendAsEmail) }

    public func verify() async throws(Google.Gmail.Failure) { try await self.contract.users.settings.sendAs.verify(userId: self.userId, sendAsEmail: self.sendAsEmail) }
}
