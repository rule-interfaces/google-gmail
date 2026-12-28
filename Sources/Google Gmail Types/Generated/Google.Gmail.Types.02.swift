public import Coder
import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        @Named("classificationLabelValues")
        public var classificationLabelValues: [Google.Gmail.ClassificationLabelValue]?
        @Named("historyId")
        public var historyId: Coder::Coder.Text<UInt64>?
        public var id: String?
        @Named("internalDate")
        public var internalDate: Coder::Coder.Text<Int64>?
        @Named("labelIds")
        public var labelIds: [String]?
        public var payload: Google.Gmail.MessagePart?
        public var raw: IETF.RFC.`4648`.Base64.URL.Bytes?
        @Named("sizeEstimate")
        public var sizeEstimate: Int32?
        public var snippet: String?
        @Named("threadId")
        public var threadId: String?

        public init(
            classificationLabelValues: [Google.Gmail.ClassificationLabelValue]? = nil,
            historyId: Coder::Coder.Text<UInt64>? = nil,
            id: String? = nil,
            internalDate: Coder::Coder.Text<Int64>? = nil,
            labelIds: [String]? = nil,
            payload: Google.Gmail.MessagePart? = nil,
            raw: IETF.RFC.`4648`.Base64.URL.Bytes? = nil,
            sizeEstimate: Int32? = nil,
            snippet: String? = nil,
            threadId: String? = nil
        ) {
            self.classificationLabelValues = classificationLabelValues
            self.historyId = historyId
            self.id = id
            self.internalDate = internalDate
            self.labelIds = labelIds
            self.payload = payload
            self.raw = raw
            self.sizeEstimate = sizeEstimate
            self.snippet = snippet
            self.threadId = threadId
        }
    }
}
