public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CseKeyPair: Hashable, Sendable, JSON.Coded {
        @Named("disableTime")
        public var disableTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("enablementState")
        public var enablementState: Google.Gmail.CseKeyPair.EnablementState?
        @Named("keyPairId")
        public var keyPairId: String?
        public var pem: String?
        public var pkcs7: String?
        @Named("privateKeyMetadata")
        public var privateKeyMetadata: [Google.Gmail.CsePrivateKeyMetadata]?
        @Named("subjectEmailAddresses")
        public var subjectEmailAddresses: [String]?

        public init(
            disableTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            enablementState: Google.Gmail.CseKeyPair.EnablementState? = nil,
            keyPairId: String? = nil,
            pem: String? = nil,
            pkcs7: String? = nil,
            privateKeyMetadata: [Google.Gmail.CsePrivateKeyMetadata]? = nil,
            subjectEmailAddresses: [String]? = nil
        ) {
            self.disableTime = disableTime
            self.enablementState = enablementState
            self.keyPairId = keyPairId
            self.pem = pem
            self.pkcs7 = pkcs7
            self.privateKeyMetadata = privateKeyMetadata
            self.subjectEmailAddresses = subjectEmailAddresses
        }
    }
}

extension Google.Gmail.CseKeyPair.EnablementState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "stateUnspecified": .stateUnspecified
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "stateUnspecified"
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Google.Gmail.CseKeyPair {
    public enum EnablementState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case enabled
        case disabled
        case other(String)
    }
}
