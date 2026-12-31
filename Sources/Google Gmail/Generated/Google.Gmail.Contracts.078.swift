public import Coder
public import Google_Gmail_Types

extension Google.Gmail.Path.User {
    public struct History: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User {
    public var history: Google.Gmail.Path.User.History { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.History {
    public func list(
        historyTypes: [GoogleGmailContracts.API.Users.History.Request.ListQuery.HistoryTypes]? = nil,
        labelId: String? = nil,
        maxResults: UInt32? = nil,
        pageToken: String? = nil,
        startHistoryId: Coder::Coder.Text<UInt64>? = nil,
        fields: String? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.ListHistoryResponse {
        try await self.contract.users.history.list(
            userId: self.userId,
            GoogleGmailContracts.API.Users.History.Request.ListQuery(
                historyTypes: historyTypes,
                labelId: labelId,
                maxResults: maxResults,
                pageToken: pageToken,
                startHistoryId: startHistoryId,
                fields: fields
            )
        )
    }
}
