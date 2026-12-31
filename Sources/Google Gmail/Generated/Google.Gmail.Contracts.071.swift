public import Coder
public import Google_Gmail_Types
public import IETF_RFC_4648

extension Google.Gmail.Path.User.Messages {
    public struct Send: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Messages {
    public var send: Google.Gmail.Path.User.Messages.Send { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Messages.Send {
    public func create(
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
        try await self.contract.users.messages.send.create(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Messages.Send.Request.CreateQuery(fields: fields),
            GoogleGmailContracts.API.Users.Messages.Send.Request.Create(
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
