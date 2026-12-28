import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMessagesResponse: Hashable, Sendable, JSON.Coded {
        public var messages: [Google.Gmail.Message]?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("resultSizeEstimate")
        public var resultSizeEstimate: UInt32?

        public init(messages: [Google.Gmail.Message]? = nil, nextPageToken: String? = nil, resultSizeEstimate: UInt32? = nil) {
            self.messages = messages
            self.nextPageToken = nextPageToken
            self.resultSizeEstimate = resultSizeEstimate
        }
    }
}
