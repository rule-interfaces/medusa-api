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
public import Medusa_Types_1
public import Medusa_Types_2

extension MedusaContracts.API.Store {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Returns: Returns.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: MedusaContracts.API.Store.Returns.Request.CreateQuery,
                _ headers: MedusaContracts.API.Store.Returns.Request.CreateHeaders,
                _ request: MedusaContracts.API.Store.Returns.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.StoreReturnResponse
        }
    }
}

extension MedusaContracts.API.Store.Returns: HTTP.Interface {}

extension MedusaContracts.API.Store.Returns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "store/returns"
        HTTP.Query.form(MedusaContracts.API.Store.Returns.Request.CreateQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Returns.Request.CreateHeaders.self)
        HTTP.Body.json(MedusaContracts.API.Store.Returns.Request.Create.self)
    }
}

extension MedusaContracts.API.Store.Returns {
    public enum Request {}
}

extension MedusaContracts.API.Store.Returns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var locale: String?

        public init(locale: String? = nil) {
            self.locale = locale
        }
    }
}

extension MedusaContracts.API.Store.Returns.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Returns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var orderId: String
        public var items: [Medusa.StoreCreateReturnItem]
        public var returnShipping: Medusa.StoreCreateReturnShipping
        public var note: String?
        public var receiveNow: Bool?
        public var locationId: String?

        public init(orderId: String, items: [Medusa.StoreCreateReturnItem], returnShipping: Medusa.StoreCreateReturnShipping, note: String? = nil, receiveNow: Bool? = nil, locationId: String? = nil) {
            self.orderId = orderId
            self.items = items
            self.returnShipping = returnShipping
            self.note = note
            self.receiveNow = receiveNow
            self.locationId = locationId
        }
    }
}

extension MedusaContracts.API.Store.Returns.Request.CreateHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Returns.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}
