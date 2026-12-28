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
    public struct LineItems: LineItems.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ query: MedusaContracts.API.Store.Carts.LineItems.Request.CreateQuery,
                _ headers: MedusaContracts.API.Store.Carts.LineItems.Request.CreateHeaders,
                _ request: MedusaContracts.API.Store.Carts.LineItems.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.StoreCartResponse
            func update(
                id: String,
                lineId: String,
                _ query: MedusaContracts.API.Store.Carts.LineItems.Request.UpdateQuery,
                _ headers: MedusaContracts.API.Store.Carts.LineItems.Request.UpdateHeaders,
                _ request: MedusaContracts.API.Store.Carts.LineItems.Request.Update
            ) async throws(Medusa.Failure) -> Medusa.StoreCartResponse
            func delete(
                id: String,
                lineId: String,
                _ query: MedusaContracts.API.Store.Carts.LineItems.Request.DeleteQuery,
                _ headers: MedusaContracts.API.Store.Carts.LineItems.Request.DeleteHeaders
            ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Carts.LineItems.Reply.Delete
        }
    }
}

extension MedusaContracts.API.Store.Carts.LineItems: HTTP.Interface {}

extension MedusaContracts.API.Store.Carts.LineItems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "store/carts"
        \.id
        "line-items"
        HTTP.Query.form(MedusaContracts.API.Store.Carts.LineItems.Request.CreateQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Carts.LineItems.Request.CreateHeaders.self)
        HTTP.Body.json(MedusaContracts.API.Store.Carts.LineItems.Request.Create.self)
    }
}

extension MedusaContracts.API.Store.Carts.LineItems.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "store/carts"
        \.id
        "line-items"
        \.lineId
        HTTP.Query.form(MedusaContracts.API.Store.Carts.LineItems.Request.UpdateQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Carts.LineItems.Request.UpdateHeaders.self)
        HTTP.Body.json(MedusaContracts.API.Store.Carts.LineItems.Request.Update.self)
    }
}

extension MedusaContracts.API.Store.Carts.LineItems.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "store/carts"
        \.id
        "line-items"
        \.lineId
        HTTP.Query.form(MedusaContracts.API.Store.Carts.LineItems.Request.DeleteQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Carts.LineItems.Request.DeleteHeaders.self)
    }
}

extension MedusaContracts.API.Store.Carts.LineItems {
    public enum Request {}
}

extension MedusaContracts.API.Store.Carts.LineItems.Request {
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

extension MedusaContracts.API.Store.Carts.LineItems.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts.LineItems.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var variantId: String
        public var quantity: Double
        public var metadata: JSON?
        public var additionalData: JSON?

        public init(variantId: String, quantity: Double, metadata: JSON? = nil, additionalData: JSON? = nil) {
            self.variantId = variantId
            self.quantity = quantity
            self.metadata = metadata
            self.additionalData = additionalData
        }
    }
}

extension MedusaContracts.API.Store.Carts.LineItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var locale: String?

        public init(fields: String? = nil, locale: String? = nil) {
            self.fields = fields
            self.locale = locale
        }
    }
}

extension MedusaContracts.API.Store.Carts.LineItems.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts.LineItems.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var quantity: Double
        public var metadata: JSON?
        public var additionalData: JSON?

        public init(quantity: Double, metadata: JSON? = nil, additionalData: JSON? = nil) {
            self.quantity = quantity
            self.metadata = metadata
            self.additionalData = additionalData
        }
    }
}

extension MedusaContracts.API.Store.Carts.LineItems.Request {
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

extension MedusaContracts.API.Store.Carts.LineItems.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts.LineItems {
    public enum Reply {}
}

extension MedusaContracts.API.Store.Carts.LineItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool
        public var parent: Medusa.StoreCart?

        @inline(never)
        public init(id: String, object: String, deleted: Bool, parent: Medusa.StoreCart? = nil) {
            self.id = id
            self.object = object
            self.deleted = deleted
            self.parent = parent
        }
    }
}

extension MedusaContracts.API.Store.Carts.LineItems.Request.CreateHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Carts.LineItems.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts.LineItems.Request.UpdateHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Carts.LineItems.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Carts.LineItems.Request.DeleteHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Carts.LineItems.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}
