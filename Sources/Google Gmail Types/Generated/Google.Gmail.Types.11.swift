import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LabelColor: Hashable, Sendable, JSON.Coded {
        @Named("backgroundColor")
        public var backgroundColor: String?
        @Named("textColor")
        public var textColor: String?

        public init(backgroundColor: String? = nil, textColor: String? = nil) {
            self.backgroundColor = backgroundColor
            self.textColor = textColor
        }
    }
}
