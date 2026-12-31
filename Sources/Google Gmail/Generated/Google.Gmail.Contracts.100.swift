public import Google_Gmail_Types

extension Google.Gmail.Path.User.Settings.Alias {
    public struct SmimeConfig: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
        package let sendAsEmail: String
        package let id: String
    }
}

extension Google.Gmail.Path.User.Settings.Alias {
    public func smimeConfig(_ id: String) -> Google.Gmail.Path.User.Settings.Alias.SmimeConfig { .init(contract: contract, userId: userId, sendAsEmail: sendAsEmail, id: id) }
}

extension Google.Gmail.Path.User.Settings.Alias.SmimeConfig {
    public func get(fields: String? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.SmimeInfo {
        try await self.contract.users.settings.sendAs.smimeInfo.get(
            userId: self.userId,
            sendAsEmail: self.sendAsEmail,
            id: self.id,
            GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.Gmail.Failure) { try await self.contract.users.settings.sendAs.smimeInfo.delete(userId: self.userId, sendAsEmail: self.sendAsEmail, id: self.id) }

    public func setDefault() async throws(Google.Gmail.Failure) { try await self.contract.users.settings.sendAs.smimeInfo.setDefault(userId: self.userId, sendAsEmail: self.sendAsEmail, id: self.id) }
}
