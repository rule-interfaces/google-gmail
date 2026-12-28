import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListThreadsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("resultSizeEstimate")
        public var resultSizeEstimate: UInt32?
        public var threads: [Google.Gmail.Thread]?

        public init(nextPageToken: String? = nil, resultSizeEstimate: UInt32? = nil, threads: [Google.Gmail.Thread]? = nil) {
            self.nextPageToken = nextPageToken
            self.resultSizeEstimate = resultSizeEstimate
            self.threads = threads
        }
    }
}
