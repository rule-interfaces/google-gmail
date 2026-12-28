import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterCriteria: Hashable, Sendable, JSON.Coded {
        @Named("excludeChats")
        public var excludeChats: Bool?
        public var from: String?
        @Named("hasAttachment")
        public var hasAttachment: Bool?
        @Named("negatedQuery")
        public var negatedQuery: String?
        public var query: String?
        public var size: Int32?
        @Named("sizeComparison")
        public var sizeComparison: Google.Gmail.FilterCriteria.SizeComparison?
        public var subject: String?
        public var to: String?

        public init(
            excludeChats: Bool? = nil,
            from: String? = nil,
            hasAttachment: Bool? = nil,
            negatedQuery: String? = nil,
            query: String? = nil,
            size: Int32? = nil,
            sizeComparison: Google.Gmail.FilterCriteria.SizeComparison? = nil,
            subject: String? = nil,
            to: String? = nil
        ) {
            self.excludeChats = excludeChats
            self.from = from
            self.hasAttachment = hasAttachment
            self.negatedQuery = negatedQuery
            self.query = query
            self.size = size
            self.sizeComparison = sizeComparison
            self.subject = subject
            self.to = to
        }
    }
}

extension Google.Gmail.FilterCriteria.SizeComparison {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unspecified": .unspecified
            case "smaller": .smaller
            case "larger": .larger
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unspecified: "unspecified"
        case .smaller: "smaller"
        case .larger: "larger"
        case .other(let value): value
        }
    }
}

extension Google.Gmail.FilterCriteria {
    public enum SizeComparison: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unspecified
        case smaller
        case larger
        case other(String)
    }
}
