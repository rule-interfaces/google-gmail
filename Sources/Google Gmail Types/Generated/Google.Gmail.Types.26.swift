public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFiltersResponse: Hashable, Sendable, JSON.Coded {
        public var filter: [Google.Gmail.Filter]?

        public init(filter: [Google.Gmail.Filter]? = nil) {
            self.filter = filter
        }
    }
}
