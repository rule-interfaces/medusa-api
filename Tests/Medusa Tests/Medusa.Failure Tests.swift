import Byte
import HTTP
import HTTP_Router
import IETF_RFC_9110
import Medusa
import Testing

#if HTTPClient
    import HTTP_Client
    import HTTP_Client_Interface
#endif

@Suite struct `Medusa.Failure Tests` {}

extension `Medusa.Failure Tests` {
    @Test
    func `a reply that cannot be read fails as unreadable`() async {
        let api = Medusa.API(sending: { _ in
            HTTP.Router.Response(status: .ok, headers: [], content: "Bad Gateway".utf8.map(Byte.init(bitPattern:)))
        })

        await #expect(throws: Medusa.Failure.unreadable) {
            _ = try await Medusa.Path(api).admin.productTag("ptag_1").get()
        }
    }

    #if HTTPClient
        @Test
        func `a call that reaches no server fails as unreachable`() async {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in throw .unreachable }

            await #expect(throws: Medusa.Failure.unreachable) {
                _ = try await Medusa.Path(Medusa.API(over: network)).admin.productTag("ptag_1").get()
            }
        }
    #endif
}
