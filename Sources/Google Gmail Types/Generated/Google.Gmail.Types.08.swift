public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Profile: Hashable, Sendable, JSON.Coded {
        @Named("emailAddress")
        public var emailAddress: String?
        @Named("historyId")
        public var historyId: Coder::Coder.Text<UInt64>?
        @Named("messagesTotal")
        public var messagesTotal: Int32?
        @Named("threadsTotal")
        public var threadsTotal: Int32?

        public init(emailAddress: String? = nil, historyId: Coder::Coder.Text<UInt64>? = nil, messagesTotal: Int32? = nil, threadsTotal: Int32? = nil) {
            self.emailAddress = emailAddress
            self.historyId = historyId
            self.messagesTotal = messagesTotal
            self.threadsTotal = threadsTotal
        }
    }
}
