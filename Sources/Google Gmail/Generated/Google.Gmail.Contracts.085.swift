public import Coder
public import Google_Gmail_Types

extension Google.Gmail.Path.User.Settings {
    public struct Vacation: Sendable {
        package let contract: GoogleGmailContracts.API
        package let userId: String
    }
}

extension Google.Gmail.Path.User.Settings {
    public var vacation: Google.Gmail.Path.User.Settings.Vacation { .init(contract: contract, userId: userId) }
}

extension Google.Gmail.Path.User.Settings.Vacation {
    public func get(fields: String? = nil) async throws(Google.Gmail.Failure) -> Google.Gmail.VacationSettings {
        try await self.contract.users.settings.vacation.get(userId: self.userId, GoogleGmailContracts.API.Users.Settings.Vacation.Request.GetQuery(fields: fields))
    }

    public func replace(
        fields: String? = nil,
        enableAutoReply: Bool? = nil,
        endTime: Coder::Coder.Text<Int64>? = nil,
        responseBodyHtml: String? = nil,
        responseBodyPlainText: String? = nil,
        responseSubject: String? = nil,
        restrictToContacts: Bool? = nil,
        restrictToDomain: Bool? = nil,
        startTime: Coder::Coder.Text<Int64>? = nil
    ) async throws(Google.Gmail.Failure) -> Google.Gmail.VacationSettings {
        try await self.contract.users.settings.vacation.replace(
            userId: self.userId,
            GoogleGmailContracts.API.Users.Settings.Vacation.Request.ReplaceQuery(fields: fields),
            GoogleGmailContracts.API.Users.Settings.Vacation.Request.Replace(
                enableAutoReply: enableAutoReply,
                endTime: endTime,
                responseBodyHtml: responseBodyHtml,
                responseBodyPlainText: responseBodyPlainText,
                responseSubject: responseSubject,
                restrictToContacts: restrictToContacts,
                restrictToDomain: restrictToDomain,
                startTime: startTime
            )
        )
    }
}
