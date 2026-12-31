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
    public struct Request: Request.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ query: MedusaContracts.API.Store.Orders.Transfer.Request.Request.CreateQuery,
                _ headers: MedusaContracts.API.Store.Orders.Transfer.Request.Request.CreateHeaders,
                _ request: MedusaContracts.API.Store.Orders.Transfer.Request.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.StoreOrderResponse
        }
    }
}

extension MedusaContracts.API.Store.Orders.Transfer.Request: HTTP.Interface {}

extension MedusaContracts.API.Store.Orders.Transfer.Request.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "store/orders"
        \.id
        "transfer/request"
        HTTP.Query.form(MedusaContracts.API.Store.Orders.Transfer.Request.Request.CreateQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Orders.Transfer.Request.Request.CreateHeaders.self)
        HTTP.Body.json(MedusaContracts.API.Store.Orders.Transfer.Request.Request.Create.self)
    }
}

extension MedusaContracts.API.Store.Orders.Transfer.Request {
    public enum Request {}
}

extension MedusaContracts.API.Store.Orders.Transfer.Request.Request {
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

extension MedusaContracts.API.Store.Orders.Transfer.Request.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Orders.Transfer.Request.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var updateOrderEmail: Bool?

        public init(description: String? = nil, updateOrderEmail: Bool? = nil) {
            self.description = description
            self.updateOrderEmail = updateOrderEmail
        }
    }
}

extension MedusaContracts.API.Store.Orders.Transfer.Request.Request.CreateHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Orders.Transfer.Request.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}
