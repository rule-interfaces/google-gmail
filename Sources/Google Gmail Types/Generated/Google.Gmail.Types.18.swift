import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCseIdentitiesResponse: Hashable, Sendable, JSON.Coded {
        @Named("cseIdentities")
        public var cseIdentities: [Google.Gmail.CseIdentity]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(cseIdentities: [Google.Gmail.CseIdentity]? = nil, nextPageToken: String? = nil) {
            self.cseIdentities = cseIdentities
            self.nextPageToken = nextPageToken
        }
    }
}
