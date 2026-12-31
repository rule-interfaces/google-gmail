public import Coder
public import Google_Gmail_Types
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_4648

extension Google.Gmail.Path.User.Messages.Import {
    public struct Resumable: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Messages.Import {
    public var resumable: Google.Gmail.Path.User.Messages.Import.Resumable { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Messages.Import.Resumable {
    public func create(
        deleted: Bool? = nil,
        internalDateSource: GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.CreateQuery.InternalDateSource? = nil,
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
        threadId: String? = nil,
        xUploadContentType: String? = nil,
        xUploadContentLength: Int64? = nil
    ) async throws(Google.Gmail.Failure) {
        _ = try await self.contract.users.messages.`import`.resumable.create(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.CreateQuery(
                deleted: deleted,
                internalDateSource: internalDateSource,
                neverMarkSpam: neverMarkSpam,
                processForCalendar: processForCalendar,
                fields: fields
            ),
            GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.CreateHeaders(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength),
            GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.Create(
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

    public func createReply(
        deleted: Bool? = nil,
        internalDateSource: GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.CreateQuery.InternalDateSource? = nil,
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
        threadId: String? = nil,
        xUploadContentType: String? = nil,
        xUploadContentLength: Int64? = nil
    ) async throws(Google.Gmail.Failure) -> HTTP.Reply.Message<GoogleGmailContracts.API.Users.Messages.Import.Resumable.Reply.CreateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.users.messages.`import`.resumable.create(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.CreateQuery(
                deleted: deleted,
                internalDateSource: internalDateSource,
                neverMarkSpam: neverMarkSpam,
                processForCalendar: processForCalendar,
                fields: fields
            ),
            GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.CreateHeaders(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength),
            GoogleGmailContracts.API.Users.Messages.Import.Resumable.Request.Create(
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
