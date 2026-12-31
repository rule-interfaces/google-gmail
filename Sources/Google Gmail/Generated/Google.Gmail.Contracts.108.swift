public import Google_Gmail_Types

extension Google.Gmail.Path.User {
    public struct Label: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
        package let id: String
    }
}

extension Google.Gmail.Path.User {
    public func label(_ id: String) -> Google.Gmail.Path.User.Label { .init(contract: contract, userId: userId, id: id) }
}

extension Google.Gmail.Path.User.Label {
    public func get(fields: String? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.Label {
        try await self.contract.users.labels.get(userId: self.userId, id: self.id, GoogleGmailContracts.API.Users.Labels.Request.GetQuery(fields: fields))
    }

    public func replace(
        fields: String? = nil,
        color: Google.Gmail.LabelColor? = nil,
        id: String? = nil,
        labelListVisibility: GoogleGmailContracts.API.Users.Labels.Request.Replace.LabelListVisibility? = nil,
        messageListVisibility: GoogleGmailContracts.API.Users.Labels.Request.Replace.MessageListVisibility? = nil,
        messagesTotal: Int32? = nil,
        messagesUnread: Int32? = nil,
        name: String? = nil,
        threadsTotal: Int32? = nil,
        threadsUnread: Int32? = nil,
        type: GoogleGmailContracts.API.Users.Labels.Request.Replace.TypeValue? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.Label {
        try await self.contract.users.labels.replace(
            userId: self.userId,
            id: self.id,
            GoogleGmailContracts.API.Users.Labels.Request.ReplaceQuery(fields: fields),
            GoogleGmailContracts.API.Users.Labels.Request.Replace(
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

    public func update(
        fields: String? = nil,
        color: Google.Gmail.LabelColor? = nil,
        id: String? = nil,
        labelListVisibility: GoogleGmailContracts.API.Users.Labels.Request.Update.LabelListVisibility? = nil,
        messageListVisibility: GoogleGmailContracts.API.Users.Labels.Request.Update.MessageListVisibility? = nil,
        messagesTotal: Int32? = nil,
        messagesUnread: Int32? = nil,
        name: String? = nil,
        threadsTotal: Int32? = nil,
        threadsUnread: Int32? = nil,
        type: GoogleGmailContracts.API.Users.Labels.Request.Update.TypeValue? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.Label {
        try await self.contract.users.labels.update(
            userId: self.userId,
            id: self.id,
            GoogleGmailContracts.API.Users.Labels.Request.UpdateQuery(fields: fields),
            GoogleGmailContracts.API.Users.Labels.Request.Update(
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

    public func delete() async throws(Google.Gmail.Failure) { try await self.contract.users.labels.delete(userId: self.userId, id: self.id) }
}
