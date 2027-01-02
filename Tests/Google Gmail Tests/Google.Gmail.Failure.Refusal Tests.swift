import Byte
import Google_Gmail
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

@Suite struct `Google.Gmail.Failure.Refusal Tests` {}

extension `Google.Gmail.Failure.Refusal Tests` {
    static func answering(_ status: HTTP.Status, _ body: String) -> Google.Gmail.Path {
        Google.Gmail.Path(
            Google.Gmail.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: [Byte](utf8: body))
            })
        )
    }

    @Test
    func `a refusal keeps Google's code, status, words and details`() async {
        let gmail = Self.answering(
            .notFound,
            """
            {"error": {"code": 404, "message": "Requested entity was not found (message=m).", "status": "NOT_FOUND",
                       "details": [{"@type": "type.googleapis.com/google.rpc.ErrorInfo"}]}}
            """
        )
        await #expect {
            try await gmail.user("me").message("m").delete()
        } throws: { error in
            guard case Google.Gmail.Failure.refused(.notFound, let explanation?) = error else { return false }
            return explanation.code == 404 && explanation.status == "NOT_FOUND"
                && explanation.message == "Requested entity was not found (message=m)." && explanation.details?.count == 1
        }
    }

    @Test
    func `a refusal that is no JSON keeps its status`() async {
        await #expect(throws: Google.Gmail.Failure.refused(.badGateway, nil)) {
            try await Self.answering(.badGateway, "<html>").user("me").message("m").delete()
        }
    }

    @Test
    func `a refusal is written as Google writes it and read back`() throws {
        let refusal = Google.Gmail.Failure.Refusal()
        let failure = Google.Gmail.Failure.refused(.conflict, .init(code: 409, message: "Exists.", status: "ALREADY_EXISTS"))
        var response = HTTP.Router.Response(status: .ok, headers: [], content: nil)
        try refusal.serialize(failure, into: &response)
        #expect(response.status == .conflict)
        #expect(try refusal.parse(&response) == failure)
    }
}

extension `Google.Gmail.Failure.Refusal Tests` {

    @Test
    func `a refusal inside a list keeps Google's explanation`() throws {
        var response = HTTP.Router.Response(
            status: .badRequest,
            headers: [],
            content: [Byte](utf8: #"[{"error": {"code": 400, "message": "Bad query.", "status": "INVALID_ARGUMENT"}}]"#)
        )
        let failure = try Google.Gmail.Failure.Refusal().parse(&response)
        #expect(failure == .refused(.badRequest, .init(code: 400, message: "Bad query.", status: "INVALID_ARGUMENT")))
    }
}
