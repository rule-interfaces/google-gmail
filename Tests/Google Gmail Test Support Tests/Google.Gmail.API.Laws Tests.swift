import Google_Gmail
import Google_Gmail_Test_Support
import Testing

@Suite struct `Google.Gmail.API.Laws Tests` {}

extension `Google.Gmail.API.Laws Tests` {
    static let calls: [(call: Google.Gmail.API.Call, method: HTTP.Method, target: String)] = [
        (.users(.messages(.send(.create(.init(userId: "me", .init(), .init(threadId: "t")))))), .post, "/gmail/v1/users/me/messages/send"),
        (.users(.messages(.get(.init(userId: "me", id: "m", .init(format: .raw))))), .get, "/gmail/v1/users/me/messages/m?format=raw"),
        (.users(.messages(.list(.init(userId: "me", .init(maxResults: 2))))), .get, "/gmail/v1/users/me/messages?maxResults=2"),
        (.users(.messages(.trash(.init(userId: "me", id: "m", .init())))), .post, "/gmail/v1/users/me/messages/m/trash"),
        (.users(.messages(.attachments(.get(.init(userId: "me", id: "m", attachmentId: "a"))))), .get, "/gmail/v1/users/me/messages/m/attachments/a"),
        (.users(.labels(.delete(.init(userId: "me", id: "l")))), .delete, "/gmail/v1/users/me/labels/l"),
    ]

    @Test(arguments: calls)
    func `a call type is named, sent to its address and read back through the public import`(
        call: Google.Gmail.API.Call,
        method: HTTP.Method,
        target: String
    ) throws {
        let request = try Google.Gmail.API.router.request(for: call)
        #expect(request.method == method)
        #expect(request.target.reference == target)
        #expect(try Google.Gmail.API.Laws.reads(call))
    }
}
