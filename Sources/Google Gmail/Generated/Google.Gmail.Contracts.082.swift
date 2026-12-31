public import Google_Gmail_Types

extension Google.Gmail.Path.User.Settings {
    public struct Imap: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Settings {
    public var imap: Google.Gmail.Path.User.Settings.Imap { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Settings.Imap {
    public func get(fields: String? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.ImapSettings {
        try await self.contract.users.settings.imap.get(userId: self.userId, GoogleGmailContracts.API.Users.Settings.Imap.Request.GetQuery(fields: fields))
    }

    public func replace(
        fields: String? = nil,
        autoExpunge: Bool? = nil,
        enabled: Bool? = nil,
        expungeBehavior: GoogleGmailContracts.API.Users.Settings.Imap.Request.Replace.ExpungeBehavior? = nil,
        maxFolderSize: Int32? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.ImapSettings {
        try await self.contract.users.settings.imap.replace(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Settings.Imap.Request.ReplaceQuery(fields: fields),
            GoogleGmailContracts.API.Users.Settings.Imap.Request.Replace(autoExpunge: autoExpunge, enabled: enabled, expungeBehavior: expungeBehavior, maxFolderSize: maxFolderSize)
        )
    }
}
