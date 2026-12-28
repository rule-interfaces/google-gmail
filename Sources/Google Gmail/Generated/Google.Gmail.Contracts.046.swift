public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleGmailContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resumable: Resumable.Interface, Sendable {
        public protocol Interface {
            var users: GoogleGmailContracts.API.Resumable.Users { get }
        }
    }
}

extension GoogleGmailContracts.API.Resumable: HTTP.Interface {}
