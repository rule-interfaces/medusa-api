#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_6750
    import IETF_RFC_7617
    public import IETF_RFC_9110
    public import Medusa

    extension Medusa {
        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            credential: Medusa.Credential? = nil,
            publishable: Medusa.Key.Publishable? = nil,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            var located = client.origin(origin)
            if let publishable {
                located = located.header(IETF.RFC.`9110`.Field(name: Medusa.Key.Publishable.field, value: try .init(publishable.description)))
            }
            switch credential {
            case .none:
                return located

            case .key(let key):
                let basic: IETF.RFC.`7617`.Basic
                do throws(IETF.RFC.`7617`.Basic.Error) {
                    basic = try IETF.RFC.`7617`.Basic(userID: key.description, password: "")
                } catch {
                    throw .invalidFieldValue(value: "", reason: "\(error)")
                }
                return try located.basic(basic)

            case .token(let token):
                let bearer: IETF.RFC.`6750`.Bearer
                do throws(IETF.RFC.`6750`.Bearer.Error) {
                    bearer = try IETF.RFC.`6750`.Bearer(token: token.description)
                } catch {
                    throw .invalidFieldValue(value: "", reason: error.description)
                }
                return try located.bearer(bearer)
            }
        }
    }
#endif
