import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendAs: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        @Named("isDefault")
        public var isDefault: Bool?
        @Named("isPrimary")
        public var isPrimary: Bool?
        @Named("replyToAddress")
        public var replyToAddress: String?
        @Named("sendAsEmail")
        public var sendAsEmail: String?
        public var signature: String?
        @Named("smtpMsa")
        public var smtpMsa: Google.Gmail.SmtpMsa?
        @Named("treatAsAlias")
        public var treatAsAlias: Bool?
        @Named("verificationStatus")
        public var verificationStatus: Google.Gmail.SendAs.VerificationStatus?

        public init(
            displayName: String? = nil,
            isDefault: Bool? = nil,
            isPrimary: Bool? = nil,
            replyToAddress: String? = nil,
            sendAsEmail: String? = nil,
            signature: String? = nil,
            smtpMsa: Google.Gmail.SmtpMsa? = nil,
            treatAsAlias: Bool? = nil,
            verificationStatus: Google.Gmail.SendAs.VerificationStatus? = nil
        ) {
            self.displayName = displayName
            self.isDefault = isDefault
            self.isPrimary = isPrimary
            self.replyToAddress = replyToAddress
            self.sendAsEmail = sendAsEmail
            self.signature = signature
            self.smtpMsa = smtpMsa
            self.treatAsAlias = treatAsAlias
            self.verificationStatus = verificationStatus
        }
    }
}

extension Google.Gmail.SendAs.VerificationStatus {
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

extension Google.Gmail.SendAs {
    public enum VerificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verificationStatusUnspecified
        case accepted
        case pending
        case other(String)
    }
}
