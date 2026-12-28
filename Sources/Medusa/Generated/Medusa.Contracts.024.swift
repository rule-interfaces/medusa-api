import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Medusa_Types

extension MedusaContracts.API.Store {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GiftCards: GiftCards.Interface, Sendable {
        public protocol Interface {
            func get(idOrCode: String, _ query: MedusaContracts.API.Store.GiftCards.Request.GetQuery, _ headers: MedusaContracts.API.Store.GiftCards.Request.GetHeaders) async throws(Medusa.Failure)
        }
    }
}

extension MedusaContracts.API.Store.GiftCards: HTTP.Interface {}

extension MedusaContracts.API.Store.GiftCards.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "store/gift-cards"
        \.idOrCode
        HTTP.Query.form(MedusaContracts.API.Store.GiftCards.Request.GetQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.GiftCards.Request.GetHeaders.self)
    }
}

extension MedusaContracts.API.Store.GiftCards {
    public enum Request {}
}

extension MedusaContracts.API.Store.GiftCards.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var locale: String?

        public init(fields: String? = nil, locale: String? = nil) {
            self.fields = fields
            self.locale = locale
        }
    }
}

extension MedusaContracts.API.Store.GiftCards.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.GiftCards.Request.GetHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.GiftCards.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}
