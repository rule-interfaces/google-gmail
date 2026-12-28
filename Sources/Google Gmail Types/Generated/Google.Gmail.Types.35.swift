import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmtpMsa: Hashable, Sendable, JSON.Coded {
        public var host: String?
        public var password: String?
        public var port: Int32?
        @Named("securityMode")
        public var securityMode: Google.Gmail.SmtpMsa.SecurityMode?
        public var username: String?

        public init(host: String? = nil, password: String? = nil, port: Int32? = nil, securityMode: Google.Gmail.SmtpMsa.SecurityMode? = nil, username: String? = nil) {
            self.host = host
            self.password = password
            self.port = port
            self.securityMode = securityMode
            self.username = username
        }
    }
}

extension Google.Gmail.SmtpMsa.SecurityMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "securityModeUnspecified": .securityModeUnspecified
            case "none": .none
            case "ssl": .ssl
            case "starttls": .starttls
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .securityModeUnspecified: "securityModeUnspecified"
        case .none: "none"
        case .ssl: "ssl"
        case .starttls: "starttls"
        case .other(let value): value
        }
    }
}

extension Google.Gmail.SmtpMsa {
    public enum SecurityMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case securityModeUnspecified
        case none
        case ssl
        case starttls
        case other(String)
    }
}
