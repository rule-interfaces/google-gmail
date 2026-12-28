import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSendAsResponse: Hashable, Sendable, JSON.Coded {
        @Named("sendAs")
        public var sendAs: [Google.Gmail.SendAs]?

        public init(sendAs: [Google.Gmail.SendAs]? = nil) {
            self.sendAs = sendAs
        }
    }
}
