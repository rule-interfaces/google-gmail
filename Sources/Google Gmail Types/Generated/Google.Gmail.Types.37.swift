public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Thread: Hashable, Sendable, JSON.Coded {
        @Named("historyId")
        public var historyId: Coder::Coder.Text<UInt64>?
        public var id: String?
        public var messages: [Google.Gmail.Message]?
        public var snippet: String?

        public init(historyId: Coder::Coder.Text<UInt64>? = nil, id: String? = nil, messages: [Google.Gmail.Message]? = nil, snippet: String? = nil) {
            self.historyId = historyId
            self.id = id
            self.messages = messages
            self.snippet = snippet
        }
    }
}
