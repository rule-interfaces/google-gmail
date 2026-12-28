public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleGmailContracts.API.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var autoForwarding: GoogleGmailContracts.API.Users.Settings.AutoForwarding { get }
            var imap: GoogleGmailContracts.API.Users.Settings.Imap { get }
            var language: GoogleGmailContracts.API.Users.Settings.Language { get }
            var pop: GoogleGmailContracts.API.Users.Settings.Pop { get }
            var vacation: GoogleGmailContracts.API.Users.Settings.Vacation { get }
            var cse: GoogleGmailContracts.API.Users.Settings.Cse { get }
            var delegates: GoogleGmailContracts.API.Users.Settings.Delegates { get }
            var filters: GoogleGmailContracts.API.Users.Settings.Filters { get }
            var forwardingAddresses: GoogleGmailContracts.API.Users.Settings.ForwardingAddresses { get }
            var sendAs: GoogleGmailContracts.API.Users.Settings.SendAs { get }
        }
    }
}

extension GoogleGmailContracts.API.Users.Settings: HTTP.Interface {}
