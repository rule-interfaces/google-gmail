public import Google_Gmail_Types

extension Google.Gmail.Path.User.Settings {
    public struct Delegate: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
        package let delegateEmail: String
    }
}

extension Google.Gmail.Path.User.Settings {
    public func delegate(_ delegateEmail: String) -> Google.Gmail.Path.User.Settings.Delegate { .init(contract: contract, userId: userId, delegateEmail: delegateEmail) }
}

extension Google.Gmail.Path.User.Settings.Delegate {
    public func get() async throws(Google.Gmail.Failure) -> Google.Gmail.Delegate { try await self.contract.users.settings.delegates.get(userId: self.userId, delegateEmail: self.delegateEmail) }

    public func delete() async throws(Google.Gmail.Failure) { try await self.contract.users.settings.delegates.delete(userId: self.userId, delegateEmail: self.delegateEmail) }
}
