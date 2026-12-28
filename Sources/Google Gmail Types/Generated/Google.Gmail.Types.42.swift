public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct History: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<UInt64>?
        @Named("labelsAdded")
        public var labelsAdded: [Google.Gmail.HistoryLabelAdded]?
        @Named("labelsRemoved")
        public var labelsRemoved: [Google.Gmail.HistoryLabelRemoved]?
        public var messages: [Google.Gmail.Message]?
        @Named("messagesAdded")
        public var messagesAdded: [Google.Gmail.HistoryMessageAdded]?
        @Named("messagesDeleted")
        public var messagesDeleted: [Google.Gmail.HistoryMessageDeleted]?

        public init(
            id: Coder::Coder.Text<UInt64>? = nil,
            labelsAdded: [Google.Gmail.HistoryLabelAdded]? = nil,
            labelsRemoved: [Google.Gmail.HistoryLabelRemoved]? = nil,
            messages: [Google.Gmail.Message]? = nil,
            messagesAdded: [Google.Gmail.HistoryMessageAdded]? = nil,
            messagesDeleted: [Google.Gmail.HistoryMessageDeleted]? = nil
        ) {
            self.id = id
            self.labelsAdded = labelsAdded
            self.labelsRemoved = labelsRemoved
            self.messages = messages
            self.messagesAdded = messagesAdded
            self.messagesDeleted = messagesDeleted
        }
    }
}
