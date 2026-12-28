public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListLabelsResponse: Hashable, Sendable, JSON.Coded {
        public var labels: [Google.Gmail.Label]?

        public init(labels: [Google.Gmail.Label]? = nil) {
            self.labels = labels
        }
    }
}
