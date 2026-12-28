import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCseKeyPairsResponse: Hashable, Sendable, JSON.Coded {
        @Named("cseKeyPairs")
        public var cseKeyPairs: [Google.Gmail.CseKeyPair]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(cseKeyPairs: [Google.Gmail.CseKeyPair]? = nil, nextPageToken: String? = nil) {
            self.cseKeyPairs = cseKeyPairs
            self.nextPageToken = nextPageToken
        }
    }
}
