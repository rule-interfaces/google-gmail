import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagePart: Hashable, Sendable, JSON.Coded {
        public var body: Google.Gmail.MessagePartBody?
        public var filename: String?
        public var headers: [Google.Gmail.MessagePartHeader]?
        @Named("mimeType")
        public var mimeType: String?
        @Named("partId")
        public var partId: String?
        public var parts: [Google.Gmail.MessagePart]?

        public init(
            body: Google.Gmail.MessagePartBody? = nil,
            filename: String? = nil,
            headers: [Google.Gmail.MessagePartHeader]? = nil,
            mimeType: String? = nil,
            partId: String? = nil,
            parts: [Google.Gmail.MessagePart]? = nil
        ) {
            self.body = body
            self.filename = filename
            self.headers = headers
            self.mimeType = mimeType
            self.partId = partId
            self.parts = parts
        }
    }
}
