import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CseIdentity: Hashable, Sendable, JSON.Coded {
        @Named("emailAddress")
        public var emailAddress: String?
        @Named("primaryKeyPairId")
        public var primaryKeyPairId: String?
        @Named("signAndEncryptKeyPairs")
        public var signAndEncryptKeyPairs: Google.Gmail.SignAndEncryptKeyPairs?

        public init(emailAddress: String? = nil, primaryKeyPairId: String? = nil, signAndEncryptKeyPairs: Google.Gmail.SignAndEncryptKeyPairs? = nil) {
            self.emailAddress = emailAddress
            self.primaryKeyPairId = primaryKeyPairId
            self.signAndEncryptKeyPairs = signAndEncryptKeyPairs
        }
    }
}
