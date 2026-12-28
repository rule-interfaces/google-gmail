import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Gmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListForwardingAddressesResponse: Hashable, Sendable, JSON.Coded {
        @Named("forwardingAddresses")
        public var forwardingAddresses: [Google.Gmail.ForwardingAddress]?

        public init(forwardingAddresses: [Google.Gmail.ForwardingAddress]? = nil) {
            self.forwardingAddresses = forwardingAddresses
        }
    }
}
