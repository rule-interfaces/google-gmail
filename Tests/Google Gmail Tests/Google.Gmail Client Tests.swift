#if HTTPClient
    import Byte
    import Google_Gmail
    import Google_Gmail_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_6750
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Google.Gmail Client Tests` {}

    extension `Google.Gmail Client Tests` {
        static let mail = "To: friend@example.com\r\nSubject: Hi\r\n\r\nHello>?"

        static var bytes: [Byte] { mail.utf8.map(Byte.init(bitPattern:)) }

        static func sent(
            _ send: (Google.Gmail.Path) async throws -> Google.Gmail.Message
        ) async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"id":"1"}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try Google.Gmail.client(access: try IETF.RFC.`6750`.Bearer(token: "invented"), over: network)

            let reply = try await send(Google.Gmail.Path(Google.Gmail.API(over: client)))

            #expect(reply.id == "1")
            #expect(asked.withLock { $0.count } == 1)
            let request = try #require(asked.withLock { $0.first })
            #expect(request.method == .post)
            #expect(request.headers[.authorization].map(\.text) == ["Bearer invented"])
            return request
        }

        static func text(_ request: HTTP.Router.Request) -> String {
            String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
        }

        @Test
        func `a message is sent in JSON as Base64url`() async throws {
            let request = try await Self.sent { try await $0.user("me").messages.send.create(raw: .init(bytes: Self.bytes)) }

            #expect(request.target.reference == "https://gmail.googleapis.com/gmail/v1/users/me/messages/send")
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Self.text(request) == #"{"raw":"VG86IGZyaWVuZEBleGFtcGxlLmNvbQ0KU3ViamVjdDogSGkNCg0KSGVsbG8-Pw=="}"#)
        }

        @Test
        func `a message is uploaded as its own bytes with their media type`() async throws {
            let type = try HTTP.MediaType("message/rfc822")
            let request = try await Self.sent { try await $0.user("me").messages.send.upload.create(.init(), .init(Self.bytes, as: type)) }

            #expect(request.target.reference == "https://gmail.googleapis.com/upload/gmail/v1/users/me/messages/send?uploadType=media")
            #expect(request.headers[.contentType].map(\.text) == ["message/rfc822"])
            #expect(request.content == Self.bytes)
        }

        @Test
        func `a message is uploaded with its settings in one request`() async throws {
            let type = try HTTP.MediaType("message/rfc822")
            let request = try await Self.sent {
                try await $0.user("me").messages.send.upload.multipart(
                    .init(),
                    .init(root: .init(threadId: "t"), media: .init(type: type, content: Self.bytes))
                )
            }

            #expect(request.target.reference == "https://gmail.googleapis.com/upload/gmail/v1/users/me/messages/send?uploadType=multipart")
            let contentType = try #require(request.headers[.contentType].first?.text)
            #expect(contentType.hasPrefix("multipart/related"))
            let body = Self.text(request)
            #expect(body.contains(#"{"threadId":"t"}"#))
            #expect(body.contains("message/rfc822"))
            #expect(body.contains(Self.mail))
        }
    }
#endif
