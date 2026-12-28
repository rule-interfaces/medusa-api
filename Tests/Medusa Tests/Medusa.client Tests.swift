#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Medusa
    import Medusa_HTTP_Client
    import Synchronization
    import Testing

    @Suite struct `Medusa.client Tests` {}

    extension `Medusa.client Tests` {
        private static func sent(credential: Medusa.Credential?, publishable: Medusa.Key.Publishable?) async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(
                    status: .ok,
                    headers: [],
                    content: #"{"product_tag":{"id":"ptag_1","value":"new","created_at":"2024-01-01T00:00:00.000Z","updated_at":"2024-01-01T00:00:00.000Z"}}"#.utf8.map(Byte.init(bitPattern:))
                )
            }
            let client = try Medusa.client(at: IETF.RFC.`3986`.URI("http://localhost:9000"), credential: credential, publishable: publishable, over: network)
            _ = try await Medusa.Path(Medusa.API(over: client)).admin.productTags.create(.init(), .init(value: "new"))
            return try #require(asked.withLock { $0.first })
        }

        @Test
        func `the client sends a whole request to the server, with the secret key as Basic`() async throws {
            let request = try await Self.sent(credential: .key("sk_1"), publishable: nil)

            #expect(request.method == .post)
            #expect(request.target.reference == "http://localhost:9000/admin/product-tags")
            #expect(request.headers[.authorization].map(\.text) == ["Basic c2tfMTo="])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"value":"new"}"#)
        }

        @Test
        func `a token is sent as Bearer, and the publishable key in its own header`() async throws {
            let request = try await Self.sent(credential: .token("jwt"), publishable: "pk_1")

            #expect(request.headers[.authorization].map(\.text) == ["Bearer jwt"])
            #expect(request.headers[Medusa.Key.Publishable.field].map(\.text) == ["pk_1"])
        }
    }
#endif
