public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleGmailContracts.API.Resumable {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var drafts: GoogleGmailContracts.API.Resumable.Users.Drafts { get }
            var messages: GoogleGmailContracts.API.Resumable.Users.Messages { get }
        }
    }
}

extension GoogleGmailContracts.API.Resumable.Users: HTTP.Interface {}
