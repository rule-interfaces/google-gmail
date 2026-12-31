public import Google_Gmail_Types

extension Google.Gmail.Path.User {
    public struct Labels: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User {
    public var labels: Google.Gmail.Path.User.Labels { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Labels {
    public func list(fields: String? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.ListLabelsResponse {
        try await self.contract.users.labels.list(userId: self.userId, GoogleGmailContracts.API.Users.Labels.Request.ListQuery(fields: fields))
    }

    public func create(
        fields: String? = nil,
        color: Google.Gmail.LabelColor? = nil,
        id: String? = nil,
        labelListVisibility: GoogleGmailContracts.API.Users.Labels.Request.Create.LabelListVisibility? = nil,
        messageListVisibility: GoogleGmailContracts.API.Users.Labels.Request.Create.MessageListVisibility? = nil,
        messagesTotal: Int32? = nil,
        messagesUnread: Int32? = nil,
        name: String? = nil,
        threadsTotal: Int32? = nil,
        threadsUnread: Int32? = nil,
        type: GoogleGmailContracts.API.Users.Labels.Request.Create.TypeValue? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.Label {
        try await self.contract.users.labels.create(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Labels.Request.CreateQuery(fields: fields),
            GoogleGmailContracts.API.Users.Labels.Request.Create(
                color: color,
                id: id,
                labelListVisibility: labelListVisibility,
                messageListVisibility: messageListVisibility,
                messagesTotal: messagesTotal,
                messagesUnread: messagesUnread,
                name: name,
                threadsTotal: threadsTotal,
                threadsUnread: threadsUnread,
                type: type
            )
        )
    }
}
