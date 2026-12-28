import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImapSettings: Hashable, Sendable, JSON.Coded {
        @Named("autoExpunge")
        public var autoExpunge: Bool?
        public var enabled: Bool?
        @Named("expungeBehavior")
        public var expungeBehavior: Google.Gmail.ImapSettings.ExpungeBehavior?
        @Named("maxFolderSize")
        public var maxFolderSize: Int32?

        public init(autoExpunge: Bool? = nil, enabled: Bool? = nil, expungeBehavior: Google.Gmail.ImapSettings.ExpungeBehavior? = nil, maxFolderSize: Int32? = nil) {
            self.autoExpunge = autoExpunge
            self.enabled = enabled
            self.expungeBehavior = expungeBehavior
            self.maxFolderSize = maxFolderSize
        }
    }
}

extension Google.Gmail.ImapSettings.ExpungeBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "expungeBehaviorUnspecified": .expungeBehaviorUnspecified
            case "archive": .archive
            case "trash": .trash
            case "deleteForever": .deleteForever
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .expungeBehaviorUnspecified: "expungeBehaviorUnspecified"
        case .archive: "archive"
        case .trash: "trash"
        case .deleteForever: "deleteForever"
        case .other(let value): value
        }
    }
}

extension Google.Gmail.ImapSettings {
    public enum ExpungeBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case expungeBehaviorUnspecified
        case archive
        case trash
        case deleteForever
        case other(String)
    }
}
