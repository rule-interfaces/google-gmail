import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDraftsResponse: Hashable, Sendable, JSON.Coded {
        public var drafts: [Google.Gmail.Draft]?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("resultSizeEstimate")
        public var resultSizeEstimate: UInt32?

        public init(drafts: [Google.Gmail.Draft]? = nil, nextPageToken: String? = nil, resultSizeEstimate: UInt32? = nil) {
            self.drafts = drafts
            self.nextPageToken = nextPageToken
            self.resultSizeEstimate = resultSizeEstimate
        }
    }
}
