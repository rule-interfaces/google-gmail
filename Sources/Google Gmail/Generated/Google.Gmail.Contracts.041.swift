public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleGmailContracts.API.Resumable.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Drafts: Drafts.Interface, Sendable {
        public protocol Interface {
            var create: GoogleGmailContracts.API.Resumable.Users.Drafts.Create { get }
            var send: GoogleGmailContracts.API.Resumable.Users.Drafts.Send { get }
            var update: GoogleGmailContracts.API.Resumable.Users.Drafts.Update { get }
        }
    }
}

extension GoogleGmailContracts.API.Resumable.Users.Drafts: HTTP.Interface {}
