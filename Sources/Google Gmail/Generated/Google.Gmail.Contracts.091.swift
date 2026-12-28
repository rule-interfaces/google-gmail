public import Google_Gmail_Types

extension Google.Gmail.Path.User.Settings {
    public struct Delegates: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Settings {
    public var delegates: Google.Gmail.Path.User.Settings.Delegates { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Settings.Delegates {
    public func list() async throws(Google.Gmail.Failure) -> Google.Gmail.ListDelegatesResponse { try await self.contract.users.settings.delegates.list(userId: self.userId) }

    public func create(
        delegateEmail: String? = nil,
        verificationStatus: GoogleGmailContracts.API.Users.Settings.Delegates.Request.Create.VerificationStatus? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.Delegate {
        try await self.contract.users.settings.delegates.create(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Settings.Delegates.Request.Create(delegateEmail: delegateEmail, verificationStatus: verificationStatus)
        )
    }
}
