public import Google_Gmail_Types

extension Google.Gmail.Path.User.Settings {
    public struct ForwardingAddress: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
        package let forwardingEmail: String
    }
}

extension Google.Gmail.Path.User.Settings {
    public func forwardingAddress(_ forwardingEmail: String) -> Google.Gmail.Path.User.Settings.ForwardingAddress { .init(contract: contract, userId: userId, forwardingEmail: forwardingEmail) }
}

extension Google.Gmail.Path.User.Settings.ForwardingAddress {
    public func get(fields: String? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.ForwardingAddress {
        try await self.contract.users.settings.forwardingAddresses.get(
            userId: self.userId,
            forwardingEmail: self.forwardingEmail,
            GoogleGmailContracts.API.Users.Settings.ForwardingAddresses.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.Gmail.Failure) { try await self.contract.users.settings.forwardingAddresses.delete(userId: self.userId, forwardingEmail: self.forwardingEmail) }
}
