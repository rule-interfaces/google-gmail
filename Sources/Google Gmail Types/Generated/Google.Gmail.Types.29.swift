public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        public var action: Google.Gmail.FilterAction?
        public var criteria: Google.Gmail.FilterCriteria?
        public var id: String?

        public init(action: Google.Gmail.FilterAction? = nil, criteria: Google.Gmail.FilterCriteria? = nil, id: String? = nil) {
            self.action = action
            self.criteria = criteria
            self.id = id
        }
    }
}
