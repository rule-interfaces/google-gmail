public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDelegatesResponse: Hashable, Sendable, JSON.Coded {
        public var delegates: [Google.Gmail.Delegate]?

        public init(delegates: [Google.Gmail.Delegate]? = nil) {
            self.delegates = delegates
        }
    }
}
