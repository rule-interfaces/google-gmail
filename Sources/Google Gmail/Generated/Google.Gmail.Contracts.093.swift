public import Google_Gmail_Types

extension Google.Gmail.Path.User.Settings {
    public struct ForwardingAddresses: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Settings {
    public var forwardingAddresses: Google.Gmail.Path.User.Settings.ForwardingAddresses { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Settings.ForwardingAddresses {
    public func list(fields: String? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.ListForwardingAddressesResponse {
        try await self.contract.users.settings.forwardingAddresses.list(userId: self.userId, GoogleGmailContracts.API.Users.Settings.ForwardingAddresses.Request.ListQuery(fields: fields))
    }

    public func create(
        fields: String? = nil,
        forwardingEmail: String? = nil,
        verificationStatus: GoogleGmailContracts.API.Users.Settings.ForwardingAddresses.Request.Create.VerificationStatus? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.ForwardingAddress {
        try await self.contract.users.settings.forwardingAddresses.create(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Settings.ForwardingAddresses.Request.CreateQuery(fields: fields),
            GoogleGmailContracts.API.Users.Settings.ForwardingAddresses.Request.Create(forwardingEmail: forwardingEmail, verificationStatus: verificationStatus)
        )
    }
}
