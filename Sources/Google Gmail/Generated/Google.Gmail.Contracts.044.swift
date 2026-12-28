public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleGmailContracts.API.Resumable.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            var `import`: GoogleGmailContracts.API.Resumable.Users.Messages.Import { get }
            var send: GoogleGmailContracts.API.Resumable.Users.Messages.Send { get }
        }
    }
}

extension GoogleGmailContracts.API.Resumable.Users.Messages: HTTP.Interface {}
