public import Coder
public import Google_Gmail_Types
public import IETF_RFC_4648

extension Google.Gmail.Path.User.Messages {
    public struct Import: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Messages {
    public var `import`: Google.Gmail.Path.User.Messages.Import { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Messages.Import {
    public func create(
        deleted: Bool? = nil,
        internalDateSource: GoogleGmailContracts.API.Users.Messages.Import.Request.CreateQuery.InternalDateSource? = nil,
        neverMarkSpam: Bool? = nil,
        processForCalendar: Bool? = nil,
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
        try await self.contract.users.messages.`import`.create(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Messages.Import.Request.CreateQuery(
                deleted: deleted,
                internalDateSource: internalDateSource,
                neverMarkSpam: neverMarkSpam,
                processForCalendar: processForCalendar,
                fields: fields
            ),
            GoogleGmailContracts.API.Users.Messages.Import.Request.Create(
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
