import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HistoryLabelRemoved: Hashable, Sendable, JSON.Coded {
        @Named("labelIds")
        public var labelIds: [String]?
        public var message: Google.Gmail.Message?

        public init(labelIds: [String]? = nil, message: Google.Gmail.Message? = nil) {
            self.labelIds = labelIds
            self.message = message
        }
    }
}
