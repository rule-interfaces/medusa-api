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

extension MedusaContracts.API.Store {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentProviders: PaymentProviders.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: MedusaContracts.API.Store.PaymentProviders.Request.ListQuery,
                _ headers: MedusaContracts.API.Store.PaymentProviders.Request.ListHeaders
            ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.PaymentProviders.Reply.List
        }
    }
}

extension MedusaContracts.API.Store.PaymentProviders: HTTP.Interface {}

extension MedusaContracts.API.Store.PaymentProviders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "store/payment-providers"
        HTTP.Query.form(MedusaContracts.API.Store.PaymentProviders.Request.ListQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.PaymentProviders.Request.ListHeaders.self)
    }
}

extension MedusaContracts.API.Store.PaymentProviders {
    public enum Request {}
}

extension MedusaContracts.API.Store.PaymentProviders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var regionId: String
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var withDeleted: Bool?
        public var locale: String?

        public init(regionId: String, fields: String? = nil, offset: Double? = nil, limit: Double? = nil, order: String? = nil, withDeleted: Bool? = nil, locale: String? = nil) {
            self.regionId = regionId
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.withDeleted = withDeleted
            self.locale = locale
        }
    }
}

extension MedusaContracts.API.Store.PaymentProviders.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.PaymentProviders {
    public enum Reply {}
}

extension MedusaContracts.API.Store.PaymentProviders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var paymentProviders: [Medusa.StorePaymentProvider]

        public init(limit: Double, offset: Double, count: Double, paymentProviders: [Medusa.StorePaymentProvider]) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.paymentProviders = paymentProviders
        }
    }
}

extension MedusaContracts.API.Store.PaymentProviders.Request.ListHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.PaymentProviders.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}
