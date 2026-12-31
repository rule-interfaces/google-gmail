public import Google_Gmail_Types

extension Google.Gmail.Path.User {
    public struct Profile: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User {
    public var profile: Google.Gmail.Path.User.Profile { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Profile {
    public func get(fields: String? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.Profile {
        try await self.contract.users.profile.get(userId: self.userId, GoogleGmailContracts.API.Users.Profile.Request.GetQuery(fields: fields))
    }
}
