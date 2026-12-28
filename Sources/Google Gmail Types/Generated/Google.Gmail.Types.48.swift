public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HistoryMessageDeleted: Hashable, Sendable, JSON.Coded {
        public var message: Google.Gmail.Message?

        public init(message: Google.Gmail.Message? = nil) {
            self.message = message
        }
    }
}
