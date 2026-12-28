import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagePartBody: Hashable, Sendable, JSON.Coded {
        @Named("attachmentId")
        public var attachmentId: String?
        public var data: IETF.RFC.`4648`.Base64.URL.Bytes?
        public var size: Int32?

        public init(attachmentId: String? = nil, data: IETF.RFC.`4648`.Base64.URL.Bytes? = nil, size: Int32? = nil) {
            self.attachmentId = attachmentId
            self.data = data
            self.size = size
        }
    }
}
