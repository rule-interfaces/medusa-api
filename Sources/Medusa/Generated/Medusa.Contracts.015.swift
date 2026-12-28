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

extension MedusaContracts.API.Store.Carts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GiftCards: GiftCards.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ query: MedusaContracts.API.Store.Carts.GiftCards.Request.CreateQuery,
                _ headers: MedusaContracts.API.Store.Carts.GiftCards.Request.CreateHeaders,
                _ request: MedusaContracts.API.Store.Carts.GiftCards.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.StoreCartResponse
            func delete(
                id: String,
                _ query: MedusaContracts.API.Store.Carts.GiftCards.Request.DeleteQuery,
                _ headers: MedusaContracts.API.Store.Carts.GiftCards.Request.DeleteHeaders,
                _ request: MedusaContracts.API.Store.Carts.GiftCards.Request.Delete
            ) async throws(Medusa.Failure) -> Medusa.StoreCartResponse
        }
    }
}

extension MedusaContracts.API.Store.Carts.GiftCards: HTTP.Interface {}

extension MedusaContracts.API.Store.Carts.GiftCards.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "store/carts"
        \.id
        "gift-cards"
        HTTP.Query.form(MedusaContracts.API.Store.Carts.GiftCards.Request.CreateQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Carts.GiftCards.Request.CreateHeaders.self)
        HTTP.Body.json(MedusaContracts.API.Store.Carts.GiftCards.Request.Create.self)
    }
}

extension MedusaContracts.API.Store.Carts.GiftCards.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "store/carts"
        \.id
        "gift-cards"
        HTTP.Query.form(MedusaContracts.API.Store.Carts.GiftCards.Request.DeleteQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Carts.GiftCards.Request.DeleteHeaders.self)
        HTTP.Body.json(MedusaContracts.API.Store.Carts.GiftCards.Request.Delete.self)
    }
}

extension MedusaContracts.API.Store.Carts.GiftCards {
    public enum Request {}
}

extension MedusaContracts.API.Store.Carts.GiftCards.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var locale: String?

        public init(locale: String? = nil) {
            self.locale = locale
        }
    }
}

extension MedusaContracts.API.Store.Carts.GiftCards.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts.GiftCards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: String

        public init(code: String) {
            self.code = code
        }
    }
}

extension MedusaContracts.API.Store.Carts.GiftCards.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var locale: String?

        public init(locale: String? = nil) {
            self.locale = locale
        }
    }
}

extension MedusaContracts.API.Store.Carts.GiftCards.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts.GiftCards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var code: String

        public init(code: String) {
            self.code = code
        }
    }
}

extension MedusaContracts.API.Store.Carts.GiftCards.Request.CreateHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Carts.GiftCards.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts.GiftCards.Request.DeleteHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Carts.GiftCards.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}
