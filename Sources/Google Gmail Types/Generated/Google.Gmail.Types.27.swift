import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterAction: Hashable, Sendable, JSON.Coded {
        @Named("addLabelIds")
        public var addLabelIds: [String]?
        public var forward: String?
        @Named("removeLabelIds")
        public var removeLabelIds: [String]?

        public init(addLabelIds: [String]? = nil, forward: String? = nil, removeLabelIds: [String]? = nil) {
            self.addLabelIds = addLabelIds
            self.forward = forward
            self.removeLabelIds = removeLabelIds
        }
    }
}
