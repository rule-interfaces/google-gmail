public import Google_Gmail_Types

extension Google.Gmail.Path.User.Messages {
    public struct BatchModify: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Messages {
    public var batchModify: Google.Gmail.Path.User.Messages.BatchModify { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Messages.BatchModify {
    public func create(
        addClassificationLabels: [Google.Gmail.ClassificationLabelValue]? = nil,
        addLabelIds: [String]? = nil,
        ids: [String]? = nil,
        removeClassificationLabelIds: [String]? = nil,
        removeLabelIds: [String]? = nil
    ) async throws(Google.Gmail.Failure) {
        try await self.contract.users.messages.batchModify.create(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Messages.BatchModify.Request.Create(
                addClassificationLabels: addClassificationLabels,
                addLabelIds: addLabelIds,
                ids: ids,
                removeClassificationLabelIds: removeClassificationLabelIds,
                removeLabelIds: removeLabelIds
            )
        )
    }
}
