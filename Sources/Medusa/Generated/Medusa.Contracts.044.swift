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

extension MedusaContracts.API.Store {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ShippingOptions: ShippingOptions.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: MedusaContracts.API.Store.ShippingOptions.Request.GetQuery,
                _ headers: MedusaContracts.API.Store.ShippingOptions.Request.GetHeaders
            ) async throws(Medusa.Failure) -> Medusa.StoreShippingOptionListResponse
            func calculate(
                id: String,
                _ query: MedusaContracts.API.Store.ShippingOptions.Request.CalculateQuery,
                _ headers: MedusaContracts.API.Store.ShippingOptions.Request.CalculateHeaders,
                _ request: MedusaContracts.API.Store.ShippingOptions.Request.Calculate
            ) async throws(Medusa.Failure) -> Medusa.StoreShippingOptionResponse
        }
    }
}

extension MedusaContracts.API.Store.ShippingOptions: HTTP.Interface {}

extension MedusaContracts.API.Store.ShippingOptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "store/shipping-options"
        HTTP.Query.form(MedusaContracts.API.Store.ShippingOptions.Request.GetQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.ShippingOptions.Request.GetHeaders.self)
    }
}

extension MedusaContracts.API.Store.ShippingOptions.Calculate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "store/shipping-options"
        \.id
        "calculate"
        HTTP.Query.form(MedusaContracts.API.Store.ShippingOptions.Request.CalculateQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.ShippingOptions.Request.CalculateHeaders.self)
        HTTP.Body.json(MedusaContracts.API.Store.ShippingOptions.Request.Calculate.self)
    }
}

extension MedusaContracts.API.Store.ShippingOptions {
    public enum Request {}
}

extension MedusaContracts.API.Store.ShippingOptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var cartId: String
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        public var isReturn: Bool?
        public var locale: String?

        public init(
            cartId: String,
            fields: String? = nil,
            offset: Double? = nil,
            limit: Double? = nil,
            order: String? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            isReturn: Bool? = nil,
            locale: String? = nil
        ) {
            self.cartId = cartId
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.and = and
            self.or = or
            self.isReturn = isReturn
            self.locale = locale
        }
    }
}

extension MedusaContracts.API.Store.ShippingOptions.Request {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.ShippingOptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CalculateQuery: Hashable, Sendable, Form.Coded {
        public var locale: String?
        public var fields: String?

        public init(locale: String? = nil, fields: String? = nil) {
            self.locale = locale
            self.fields = fields
        }
    }
}

extension MedusaContracts.API.Store.ShippingOptions.Request {
    public struct CalculateHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.ShippingOptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Calculate: Hashable, Sendable, JSON.Coded {
        public var cartId: String
        public var data: JSON?

        public init(cartId: String, data: JSON? = nil) {
            self.cartId = cartId
            self.data = data
        }
    }
}

extension MedusaContracts.API.Store.ShippingOptions.Request.GetHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.ShippingOptions.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.ShippingOptions.Request.CalculateHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.ShippingOptions.Request.CalculateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}
