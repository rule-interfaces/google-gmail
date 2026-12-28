public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VacationSettings: Hashable, Sendable, JSON.Coded {
        @Named("enableAutoReply")
        public var enableAutoReply: Bool?
        @Named("endTime")
        public var endTime: Coder::Coder.Text<Int64>?
        @Named("responseBodyHtml")
        public var responseBodyHtml: String?
        @Named("responseBodyPlainText")
        public var responseBodyPlainText: String?
        @Named("responseSubject")
        public var responseSubject: String?
        @Named("restrictToContacts")
        public var restrictToContacts: Bool?
        @Named("restrictToDomain")
        public var restrictToDomain: Bool?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<Int64>?

        public init(
            enableAutoReply: Bool? = nil,
            endTime: Coder::Coder.Text<Int64>? = nil,
            responseBodyHtml: String? = nil,
            responseBodyPlainText: String? = nil,
            responseSubject: String? = nil,
            restrictToContacts: Bool? = nil,
            restrictToDomain: Bool? = nil,
            startTime: Coder::Coder.Text<Int64>? = nil
        ) {
            self.enableAutoReply = enableAutoReply
            self.endTime = endTime
            self.responseBodyHtml = responseBodyHtml
            self.responseBodyPlainText = responseBodyPlainText
            self.responseSubject = responseSubject
            self.restrictToContacts = restrictToContacts
            self.restrictToDomain = restrictToDomain
            self.startTime = startTime
        }
    }
}
