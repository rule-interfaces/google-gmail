import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignAndEncryptKeyPairs: Hashable, Sendable, JSON.Coded {
        @Named("encryptionKeyPairId")
        public var encryptionKeyPairId: String?
        @Named("signingKeyPairId")
        public var signingKeyPairId: String?

        public init(encryptionKeyPairId: String? = nil, signingKeyPairId: String? = nil) {
            self.encryptionKeyPairId = encryptionKeyPairId
            self.signingKeyPairId = signingKeyPairId
        }
    }
}
