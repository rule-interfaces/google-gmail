import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSmimeInfoResponse: Hashable, Sendable, JSON.Coded {
        @Named("smimeInfo")
        public var smimeInfo: [Google.Gmail.SmimeInfo]?

        public init(smimeInfo: [Google.Gmail.SmimeInfo]? = nil) {
            self.smimeInfo = smimeInfo
        }
    }
}
