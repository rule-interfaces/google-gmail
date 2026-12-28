public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Draft: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var message: Google.Gmail.Message?

        public init(id: String? = nil, message: Google.Gmail.Message? = nil) {
            self.id = id
            self.message = message
        }
    }
}
