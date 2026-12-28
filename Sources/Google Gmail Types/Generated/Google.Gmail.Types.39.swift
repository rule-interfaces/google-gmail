public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatchResponse: Hashable, Sendable, JSON.Coded {
        public var expiration: Coder::Coder.Text<Int64>?
        @Named("historyId")
        public var historyId: Coder::Coder.Text<UInt64>?

        public init(expiration: Coder::Coder.Text<Int64>? = nil, historyId: Coder::Coder.Text<UInt64>? = nil) {
            self.expiration = expiration
            self.historyId = historyId
        }
    }
}
