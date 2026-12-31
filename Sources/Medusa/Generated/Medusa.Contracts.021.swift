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

extension MedusaContracts.API.Store.Customers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Me: Me.Interface, Sendable {
        public protocol Interface {
            var addresses: MedusaContracts.API.Store.Customers.Me.Addresses { get }
            func get(
                _ query: MedusaContracts.API.Store.Customers.Me.Request.GetQuery,
                _ headers: MedusaContracts.API.Store.Customers.Me.Request.GetHeaders
            ) async throws(Medusa.Failure) -> Medusa.StoreCustomerResponse
            func update(
                _ query: MedusaContracts.API.Store.Customers.Me.Request.UpdateQuery,
                _ headers: MedusaContracts.API.Store.Customers.Me.Request.UpdateHeaders,
                _ request: MedusaContracts.API.Store.Customers.Me.Request.Update
            ) async throws(Medusa.Failure) -> Medusa.StoreCustomerResponse
        }
    }
}

extension MedusaContracts.API.Store.Customers.Me: HTTP.Interface {}

extension MedusaContracts.API.Store.Customers.Me.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "store/customers/me"
        HTTP.Query.form(MedusaContracts.API.Store.Customers.Me.Request.GetQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Customers.Me.Request.GetHeaders.self)
    }
}

extension MedusaContracts.API.Store.Customers.Me.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "store/customers/me"
        HTTP.Query.form(MedusaContracts.API.Store.Customers.Me.Request.UpdateQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Customers.Me.Request.UpdateHeaders.self)
        HTTP.Body.json(MedusaContracts.API.Store.Customers.Me.Request.Update.self)
    }
}

extension MedusaContracts.API.Store.Customers.Me {
    public enum Request {}
}

extension MedusaContracts.API.Store.Customers.Me.Request {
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

extension MedusaContracts.API.Store.Customers.Me.Request {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Customers.Me.Request {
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

extension MedusaContracts.API.Store.Customers.Me.Request {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Customers.Me.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var companyName: String?
        public var firstName: String?
        public var lastName: String?
        public var phone: String?
        public var metadata: JSON?

        public init(companyName: String? = nil, firstName: String? = nil, lastName: String? = nil, phone: String? = nil, metadata: JSON? = nil) {
            self.companyName = companyName
            self.firstName = firstName
            self.lastName = lastName
            self.phone = phone
            self.metadata = metadata
        }
    }
}

extension MedusaContracts.API.Store.Customers.Me.Request.GetHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Customers.Me.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Customers.Me.Request.UpdateHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Customers.Me.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}
