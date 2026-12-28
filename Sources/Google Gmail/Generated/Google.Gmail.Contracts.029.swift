public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleGmailContracts.API.Users.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cse: Cse.Interface, Sendable {
        public protocol Interface {
            var identities: GoogleGmailContracts.API.Users.Settings.Cse.Identities { get }
            var keypairs: GoogleGmailContracts.API.Users.Settings.Cse.Keypairs { get }
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings.Cse: HTTP.Interface {}
