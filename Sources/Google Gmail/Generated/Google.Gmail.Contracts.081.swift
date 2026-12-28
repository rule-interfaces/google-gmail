public import Google_Gmail_Types

extension Google.Gmail.Path.User.Settings {
    public struct AutoForwarding: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Settings {
    public var autoForwarding: Google.Gmail.Path.User.Settings.AutoForwarding { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Settings.AutoForwarding {
    public func get() async throws(Google.Gmail.Failure) -> Google.Gmail.AutoForwarding { try await self.contract.users.settings.autoForwarding.get(userId: self.userId) }

    public func replace(
        disposition: GoogleGmailContracts.API.Users.Settings.AutoForwarding.Request.Replace.Disposition? = nil,
        emailAddress: String? = nil,
        enabled: Bool? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.AutoForwarding {
        try await self.contract.users.settings.autoForwarding.replace(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Settings.AutoForwarding.Request.Replace(disposition: disposition, emailAddress: emailAddress, enabled: enabled)
        )
    }
}
