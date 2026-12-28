import Byte
import HTTP
import HTTP_Router
import Medusa
import Medusa_Test_Support
import Testing

@Suite struct `Medusa.API.Laws Tests` {}

extension `Medusa.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Medusa.API.Call = .admin(.productTags(.get(.init(id: "ptag_1", .init()))))
        let api = Medusa.API(sending: { _ in
            HTTP.Router.Response(
                status: .ok,
                headers: [],
                content: #"{"product_tag":{"id":"ptag_1","value":"new","created_at":"2024-01-01T00:00:00.000Z","updated_at":"2024-01-01T00:00:00.000Z"}}"#.utf8.map(Byte.init(bitPattern:))
            )
        })

        #expect(try Medusa.API.router.request(for: call).target.reference == "/admin/product-tags/ptag_1")
        #expect(try Medusa.API.Laws.reads(call))
        #expect(try await Medusa.Path(api).admin.productTag("ptag_1").get().productTag.value == "new")
    }
}
