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

extension MedusaContracts.API.Store.Carts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Promotions: Promotions.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ query: MedusaContracts.API.Store.Carts.Promotions.Request.CreateQuery,
                _ headers: MedusaContracts.API.Store.Carts.Promotions.Request.CreateHeaders,
                _ request: MedusaContracts.API.Store.Carts.Promotions.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.StoreCartResponse
            func delete(
                id: String,
                _ query: MedusaContracts.API.Store.Carts.Promotions.Request.DeleteQuery,
                _ headers: MedusaContracts.API.Store.Carts.Promotions.Request.DeleteHeaders,
                _ request: MedusaContracts.API.Store.Carts.Promotions.Request.Delete
            ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Carts.Promotions.Reply.Delete
        }
    }
}

extension MedusaContracts.API.Store.Carts.Promotions: HTTP.Interface {}

extension MedusaContracts.API.Store.Carts.Promotions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "store/carts"
        \.id
        "promotions"
        HTTP.Query.form(MedusaContracts.API.Store.Carts.Promotions.Request.CreateQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Carts.Promotions.Request.CreateHeaders.self)
        HTTP.Body.json(MedusaContracts.API.Store.Carts.Promotions.Request.Create.self)
    }
}

extension MedusaContracts.API.Store.Carts.Promotions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "store/carts"
        \.id
        "promotions"
        HTTP.Query.form(MedusaContracts.API.Store.Carts.Promotions.Request.DeleteQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Carts.Promotions.Request.DeleteHeaders.self)
        HTTP.Body.json(MedusaContracts.API.Store.Carts.Promotions.Request.Delete.self)
    }
}

extension MedusaContracts.API.Store.Carts.Promotions {
    public enum Request {}
}

extension MedusaContracts.API.Store.Carts.Promotions.Request {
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

extension MedusaContracts.API.Store.Carts.Promotions.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts.Promotions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var promoCodes: [String]

        public init(promoCodes: [String]) {
            self.promoCodes = promoCodes
        }
    }
}

extension MedusaContracts.API.Store.Carts.Promotions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var locale: String?

        public init(fields: String? = nil, locale: String? = nil) {
            self.fields = fields
            self.locale = locale
        }
    }
}

extension MedusaContracts.API.Store.Carts.Promotions.Request {
    public struct DeleteHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts.Promotions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var promoCodes: [String]

        public init(promoCodes: [String]) {
            self.promoCodes = promoCodes
        }
    }
}

extension MedusaContracts.API.Store.Carts.Promotions {
    public enum Reply {}
}

extension MedusaContracts.API.Store.Carts.Promotions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var cart: Medusa.StoreCart

        @inline(never)
        public init(cart: Medusa.StoreCart) {
            self.cart = cart
        }
    }
}

extension MedusaContracts.API.Store.Carts.Promotions.Request.CreateHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Carts.Promotions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts.Promotions.Request.DeleteHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Carts.Promotions.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}
