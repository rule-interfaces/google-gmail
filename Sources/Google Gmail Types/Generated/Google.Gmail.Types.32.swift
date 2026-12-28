public import Coder
import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmimeInfo: Hashable, Sendable, JSON.Coded {
        @Named("encryptedKeyPassword")
        public var encryptedKeyPassword: String?
        public var expiration: Coder::Coder.Text<Int64>?
        public var id: String?
        @Named("isDefault")
        public var isDefault: Bool?
        @Named("issuerCn")
        public var issuerCn: String?
        public var pem: String?
        public var pkcs12: IETF.RFC.`4648`.Base64.Bytes?

        public init(
            encryptedKeyPassword: String? = nil,
            expiration: Coder::Coder.Text<Int64>? = nil,
            id: String? = nil,
            isDefault: Bool? = nil,
            issuerCn: String? = nil,
            pem: String? = nil,
            pkcs12: IETF.RFC.`4648`.Base64.Bytes? = nil
        ) {
            self.encryptedKeyPassword = encryptedKeyPassword
            self.expiration = expiration
            self.id = id
            self.isDefault = isDefault
            self.issuerCn = issuerCn
            self.pem = pem
            self.pkcs12 = pkcs12
        }
    }
}
