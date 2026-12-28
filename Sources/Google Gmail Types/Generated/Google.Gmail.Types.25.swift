import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delegate: Hashable, Sendable, JSON.Coded {
        @Named("delegateEmail")
        public var delegateEmail: String?
        @Named("verificationStatus")
        public var verificationStatus: Google.Gmail.Delegate.VerificationStatus?

        public init(delegateEmail: String? = nil, verificationStatus: Google.Gmail.Delegate.VerificationStatus? = nil) {
            self.delegateEmail = delegateEmail
            self.verificationStatus = verificationStatus
        }
    }
}

extension Google.Gmail.Delegate.VerificationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "verificationStatusUnspecified": .verificationStatusUnspecified
            case "accepted": .accepted
            case "pending": .pending
            case "rejected": .rejected
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .verificationStatusUnspecified: "verificationStatusUnspecified"
        case .accepted: "accepted"
        case .pending: "pending"
        case .rejected: "rejected"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Google.Gmail.Delegate {
    public enum VerificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verificationStatusUnspecified
        case accepted
        case pending
        case rejected
        case expired
        case other(String)
    }
}
