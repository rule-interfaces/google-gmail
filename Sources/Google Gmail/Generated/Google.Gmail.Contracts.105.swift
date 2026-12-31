public import Google_Gmail_Types

extension Google.Gmail.Path.User {
    public struct Message: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
        package let id: String
    }
}

extension Google.Gmail.Path.User {
    public func message(_ id: String) -> Google.Gmail.Path.User.Message { .init(contract: contract, userId: userId, id: id) }
}

extension Google.Gmail.Path.User.Message {
    public func get(
        format: GoogleGmailContracts.API.Users.Messages.Request.GetQuery.Format? = nil,
        metadataHeaders: [String]? = nil,
        fields: String? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.Message {
        try await self.contract.users.messages.get(
            userId: self.userId,
            id: self.id,
            GoogleGmailContracts.API.Users.Messages.Request.GetQuery(format: format, metadataHeaders: metadataHeaders, fields: fields)
        )
    }

    public func delete() async throws(Google.Gmail.Failure) { try await self.contract.users.messages.delete(userId: self.userId, id: self.id) }

    public func modify(
        fields: String? = nil,
        addClassificationLabels: [Google.Gmail.ClassificationLabelValue]? = nil,
        addLabelIds: [String]? = nil,
        removeClassificationLabelIds: [String]? = nil,
        removeLabelIds: [String]? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.Message {
        try await self.contract.users.messages.modify(
            userId: self.userId,
            id: self.id,
            GoogleGmailContracts.API.Users.Messages.Request.ModifyQuery(fields: fields),
            GoogleGmailContracts.API.Users.Messages.Request.Modify(
                addClassificationLabels: addClassificationLabels,
                addLabelIds: addLabelIds,
                removeClassificationLabelIds: removeClassificationLabelIds,
                removeLabelIds: removeLabelIds
            )
        )
    }

    public func trash(fields: String? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.Message {
        try await self.contract.users.messages.trash(userId: self.userId, id: self.id, GoogleGmailContracts.API.Users.Messages.Request.TrashQuery(fields: fields))
    }

    public func untrash(fields: String? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.Message {
        try await self.contract.users.messages.untrash(userId: self.userId, id: self.id, GoogleGmailContracts.API.Users.Messages.Request.UntrashQuery(fields: fields))
    }
}
