public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListHistoryResponse: Hashable, Sendable, JSON.Coded {
        public var history: [Google.Gmail.History]?
        @Named("historyId")
        public var historyId: Coder::Coder.Text<UInt64>?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(history: [Google.Gmail.History]? = nil, historyId: Coder::Coder.Text<UInt64>? = nil, nextPageToken: String? = nil) {
            self.history = history
            self.historyId = historyId
            self.nextPageToken = nextPageToken
        }
    }
}
