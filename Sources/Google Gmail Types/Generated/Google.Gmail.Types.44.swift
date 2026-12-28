import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KaclsKeyMetadata: Hashable, Sendable, JSON.Coded {
        @Named("kaclsData")
        public var kaclsData: String?
        @Named("kaclsUri")
        public var kaclsUri: String?

        public init(kaclsData: String? = nil, kaclsUri: String? = nil) {
            self.kaclsData = kaclsData
            self.kaclsUri = kaclsUri
        }
    }
}
