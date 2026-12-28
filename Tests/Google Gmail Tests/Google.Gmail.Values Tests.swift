import Byte
import Google_Gmail
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

@Suite struct `Google.Gmail.Values Tests` {}

extension `Google.Gmail.Values Tests` {
    static let marked: [Byte] = [0xFB, 0xEF, 0xFF].map { Byte(bitPattern: $0) }

    static func answering(_ body: String) -> Google.Gmail.Path {
        Google.Gmail.Path(
            Google.Gmail.API(sending: { _ in
                HTTP.Router.Response(status: .ok, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `a message is read with its bytes in Base64url and its numbers in text`() async throws {
        let message = try await Self.answering(
            #"{"id": "m", "threadId": "t", "labelIds": ["INBOX"], "historyId": "7", "internalDate": "1798000000000", "raw": "--__"}"#
        ).user("me").message("m").get(format: .raw)

        #expect(message.raw == .init(bytes: Self.marked))
        #expect(message.historyId?.value == 7)
        #expect(message.internalDate?.value == 1_798_000_000_000)
        #expect(message.labelIds == ["INBOX"])
    }

    @Test
    func `an attachment is read without padding`() async throws {
        let body = try await Self.answering(#"{"size": 2, "data": "-_8"}"#).user("me").message("m").attachment("a").get()

        #expect(body.data == .init(bytes: [0xFB, 0xFF].map { Byte(bitPattern: $0) }))
    }

    @Test
    func `a message is written in Base64url and read again`() throws {
        let message = Google.Gmail.Message(raw: .init(bytes: Self.marked))
        let text = try Google.Gmail.Message.coder.json(message)

        #expect(String(describing: text).contains("--__"))
        #expect(try Google.Gmail.Message.coder.parse(json: text) == message)
    }
}
