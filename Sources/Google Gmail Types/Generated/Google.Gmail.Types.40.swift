import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClassificationLabelFieldValue: Hashable, Sendable, JSON.Coded {
        @Named("fieldId")
        public var fieldId: String?
        public var selection: String?

        public init(fieldId: String? = nil, selection: String? = nil) {
            self.fieldId = fieldId
            self.selection = selection
        }
    }
}
