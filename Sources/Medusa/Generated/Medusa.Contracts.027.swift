import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_2

extension MedusaContracts.API.Store.Orders.Transfer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Decline: Decline.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ query: MedusaContracts.API.Store.Orders.Transfer.Decline.Request.CreateQuery,
                _ headers: MedusaContracts.API.Store.Orders.Transfer.Decline.Request.CreateHeaders,
                _ request: MedusaContracts.API.Store.Orders.Transfer.Decline.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.StoreOrderResponse
        }
    }
}

extension MedusaContracts.API.Store.Orders.Transfer.Decline: HTTP.Interface {}

extension MedusaContracts.API.Store.Orders.Transfer.Decline.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "store/orders"
        \.id
        "transfer/decline"
        HTTP.Query.form(MedusaContracts.API.Store.Orders.Transfer.Decline.Request.CreateQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Orders.Transfer.Decline.Request.CreateHeaders.self)
        HTTP.Body.json(MedusaContracts.API.Store.Orders.Transfer.Decline.Request.Create.self)
    }
}

extension MedusaContracts.API.Store.Orders.Transfer.Decline {
    public enum Request {}
}

extension MedusaContracts.API.Store.Orders.Transfer.Decline.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var locale: String?

        public init(fields: String? = nil, locale: String? = nil) {
            self.fields = fields
            self.locale = locale
        }
    }
}

extension MedusaContracts.API.Store.Orders.Transfer.Decline.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Orders.Transfer.Decline.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}

extension MedusaContracts.API.Store.Orders.Transfer.Decline.Request.CreateHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Orders.Transfer.Decline.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}
