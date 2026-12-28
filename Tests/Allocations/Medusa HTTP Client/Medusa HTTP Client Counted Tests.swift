#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Medusa
    import Medusa_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Client of a server with a secret key and a publishable key`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "http://localhost:9000")
            let key: Medusa.Key = "sk_1"
            let publishable: Medusa.Key.Publishable = "pk_1"
            Self.record("Medusa.client(at:credential:publishable:over:)", expected: 15) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Medusa.client(at: origin, credential: .key(key), publishable: publishable, over: network))
                } catch {}
            }
        }
    }
#endif
