import Byte
import HTTP
import HTTP_Router
import IETF_RFC_9110
import JSON
import Medusa
import Testing

@Suite struct `Medusa.API Tests` {}

extension `Medusa.API Tests` {
    private static func bytes(_ text: Swift.String) -> [Byte] {
        text.utf8.map(Byte.init(bitPattern:))
    }

    private static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String) -> Medusa.Path {
        Medusa.Path(
            Medusa.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: Self.bytes(body))
            })
        )
    }

    @Test
    func `a tag as the description writes it is read and written`() throws {
        let text = #"{"product_tag":{"id":"ptag_1","value":"new","created_at":"2024-01-01T00:00:00.000Z","updated_at":"2024-01-01T00:00:00.000Z","metadata":{"a":"b"}}}"#
        let read = Self.bytes(text)
        let tag = try Medusa.AdminProductTagResponse.coder.parse(read.span)

        var written: [UInt8] = []
        try Medusa.AdminProductTagResponse.coder.serialize(tag, into: &written)
        let again = written.map(Byte.init(bitPattern:))
        #expect(try Medusa.AdminProductTagResponse.coder.parse(again.span) == tag)
        #expect(tag.productTag.createdAt.text == "2024-01-01T00:00:00.000Z")
    }

    @Test
    func `a login gives a token, and a second factor where one is asked`() async throws {
        let plain = Self.answering(.ok, #"{"token":"t"}"#)
        let challenged = Self.answering(.ok, #"{"token":"t","mfa_required":true,"mfa_challenge":{"id":"c","methods":["totp"]}}"#)
        let credentials = Self.bytes(#"{"email":"a@example.com","password":"p"}"#)
        let body = try JSON.coder.parse(credentials.span)

        let first = try await plain.auth.user("emailpass").authenticate(body)
        let second = try await challenged.auth.user("emailpass").authenticate(body)

        #expect(first == .authResponse(.init(token: "t")))
        guard case .authResponse(let response) = second else {
            Issue.record("the reply is not a token")
            return
        }
        #expect(response.mfaRequired == true)
        #expect(response.mfaChallenge?.id == "c")
    }

    @Test
    func `a session holds the authentication context, not a user`() async throws {
        let path = Self.answering(.ok, #"{"user":{"actor_id":"user_1","actor_type":"user","auth_identity_id":"authid_1","app_metadata":{"user_id":"user_1"}}}"#)

        #expect(try await path.auth.session.create().user.actorId == "user_1")
    }

    @Test
    func `a refusal gives Medusa's type, code and words`() async {
        let body = #"{"type":"not_found","code":"invalid_request_error","message":"Product tag not found"}"#
        let refused = Medusa.Failure.refused(.notFound, type: "not_found", code: "invalid_request_error", reason: "Product tag not found")

        await #expect(throws: refused) {
            _ = try await Self.answering(.notFound, body).admin.productTag("ptag_1").get()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Medusa.Failure.refused(.badRequest, type: "invalid_data", code: nil, reason: "no")
        var response = HTTP.Router.Response(status: .ok)
        try Medusa.Failure.refusal.serialize(failure, into: &response)

        #expect(try Medusa.Failure.refusal.parse(&response) == failure)
    }

    @Test
    func `a key and a token made from a string are written as that string`() {
        let text = Swift.String(repeating: "k", count: 3)

        #expect(Medusa.Key(text).description == text)
        #expect(Medusa.Key.Publishable(text).description == text)
        #expect(Medusa.Token(text).description == text)
    }
}
