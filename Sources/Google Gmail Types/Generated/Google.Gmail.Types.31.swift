import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForwardingAddress: Hashable, Sendable, JSON.Coded {
        @Named("forwardingEmail")
        public var forwardingEmail: String?
        @Named("verificationStatus")
        public var verificationStatus: Google.Gmail.ForwardingAddress.VerificationStatus?

        public init(forwardingEmail: String? = nil, verificationStatus: Google.Gmail.ForwardingAddress.VerificationStatus? = nil) {
            self.forwardingEmail = forwardingEmail
            self.verificationStatus = verificationStatus
        }
    }
}

extension Google.Gmail.ForwardingAddress.VerificationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "verificationStatusUnspecified": .verificationStatusUnspecified
            case "accepted": .accepted
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .verificationStatusUnspecified: "verificationStatusUnspecified"
        case .accepted: "accepted"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Google.Gmail.ForwardingAddress {
    public enum VerificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verificationStatusUnspecified
        case accepted
        case pending
        case other(String)
    }
}
