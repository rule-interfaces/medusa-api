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
import JSON
public import Medusa_Types
public import Medusa_Types_2

extension MedusaContracts.API.Store {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Locales: Locales.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: MedusaContracts.API.Store.Locales.Request.GetQuery,
                _ headers: MedusaContracts.API.Store.Locales.Request.GetHeaders
            ) async throws(Medusa.Failure) -> Medusa.StoreLocaleListResponse
        }
    }
}

extension MedusaContracts.API.Store.Locales: HTTP.Interface {}

extension MedusaContracts.API.Store.Locales.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "store/locales"
        HTTP.Query.form(MedusaContracts.API.Store.Locales.Request.GetQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Locales.Request.GetHeaders.self)
    }
}

extension MedusaContracts.API.Store.Locales {
    public enum Request {}
}

extension MedusaContracts.API.Store.Locales.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var locale: String?

        public init(locale: String? = nil) {
            self.locale = locale
        }
    }
}

extension MedusaContracts.API.Store.Locales.Request {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Locales.Request.GetHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Locales.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}
