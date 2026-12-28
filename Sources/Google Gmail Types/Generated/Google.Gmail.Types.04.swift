import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClassificationLabelValue: Hashable, Sendable, JSON.Coded {
        public var fields: [Google.Gmail.ClassificationLabelFieldValue]?
        @Named("labelId")
        public var labelId: String?

        public init(fields: [Google.Gmail.ClassificationLabelFieldValue]? = nil, labelId: String? = nil) {
            self.fields = fields
            self.labelId = labelId
        }
    }
}
