import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsePrivateKeyMetadata: Hashable, Sendable, JSON.Coded {
        @Named("hardwareKeyMetadata")
        public var hardwareKeyMetadata: Google.Gmail.HardwareKeyMetadata?
        @Named("kaclsKeyMetadata")
        public var kaclsKeyMetadata: Google.Gmail.KaclsKeyMetadata?
        @Named("privateKeyMetadataId")
        public var privateKeyMetadataId: String?

        public init(hardwareKeyMetadata: Google.Gmail.HardwareKeyMetadata? = nil, kaclsKeyMetadata: Google.Gmail.KaclsKeyMetadata? = nil, privateKeyMetadataId: String? = nil) {
            self.hardwareKeyMetadata = hardwareKeyMetadata
            self.kaclsKeyMetadata = kaclsKeyMetadata
            self.privateKeyMetadataId = privateKeyMetadataId
        }
    }
}
