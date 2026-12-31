public import Google_Gmail_Types

extension Google.Gmail.Path {
    public struct User: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path {
    public func user(_ userId: String) -> Google.Gmail.Path.User { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User {
    public func stop() async throws(Google.Gmail.Failure) { try await self.contract.users.stop(userId: self.userId) }

    public func watch(
        fields: String? = nil,
        labelFilterAction: GoogleGmailContracts.API.Users.Request.Watch.LabelFilterAction? = nil,
        labelFilterBehavior: GoogleGmailContracts.API.Users.Request.Watch.LabelFilterBehavior? = nil,
        labelIds: [String]? = nil,
        topicName: String? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.WatchResponse {
        try await self.contract.users.watch(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Request.WatchQuery(fields: fields),
            GoogleGmailContracts.API.Users.Request.Watch(labelFilterAction: labelFilterAction, labelFilterBehavior: labelFilterBehavior, labelIds: labelIds, topicName: topicName)
        )
    }
}
