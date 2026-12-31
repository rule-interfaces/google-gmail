public import Coder
public import Google_Gmail_Types
public import IETF_RFC_4648

extension Google.Gmail.Path.User {
    public struct Messages: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User {
    public var messages: Google.Gmail.Path.User.Messages { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Messages {
    public func list(
        includeSpamTrash: Bool? = nil,
        labelIds: [String]? = nil,
        maxResults: UInt32? = nil,
        pageToken: String? = nil,
        q: String? = nil,
        fields: String? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.ListMessagesResponse {
        try await self.contract.users.messages.list(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Messages.Request.ListQuery(includeSpamTrash: includeSpamTrash, labelIds: labelIds, maxResults: maxResults, pageToken: pageToken, q: q, fields: fields)
        )
    }

    public func create(
        deleted: Bool? = nil,
        internalDateSource: GoogleGmailContracts.API.Users.Messages.Request.CreateQuery.InternalDateSource? = nil,
        fields: String? = nil,
        classificationLabelValues: [Google.Gmail.ClassificationLabelValue]? = nil,
        historyId: Coder::Coder.Text<UInt64>? = nil,
        id: String? = nil,
        internalDate: Coder::Coder.Text<Int64>? = nil,
        labelIds: [String]? = nil,
        payload: Google.Gmail.MessagePart? = nil,
        raw: IETF.RFC.`4648`.Base64.URL.Bytes? = nil,
        sizeEstimate: Int32? = nil,
        snippet: String? = nil,
        threadId: String? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.Message {
        try await self.contract.users.messages.create(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Messages.Request.CreateQuery(deleted: deleted, internalDateSource: internalDateSource, fields: fields),
            GoogleGmailContracts.API.Users.Messages.Request.Create(
                classificationLabelValues: classificationLabelValues,
                historyId: historyId,
                id: id,
                internalDate: internalDate,
                labelIds: labelIds,
                payload: payload,
                raw: raw,
                sizeEstimate: sizeEstimate,
                snippet: snippet,
                threadId: threadId
            )
        )
    }
}
