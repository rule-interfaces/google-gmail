public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleGmailContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var users: GoogleGmailContracts.API.Users { get }
            var resumable: GoogleGmailContracts.API.Resumable { get }
        }
    }
}

extension GoogleGmailContracts.API: HTTP.Interface {}
