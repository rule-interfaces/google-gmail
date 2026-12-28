import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LanguageSettings: Hashable, Sendable, JSON.Coded {
        @Named("displayLanguage")
        public var displayLanguage: String?

        public init(displayLanguage: String? = nil) {
            self.displayLanguage = displayLanguage
        }
    }
}
