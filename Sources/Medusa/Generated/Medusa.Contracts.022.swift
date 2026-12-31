public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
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
    public struct Customers: Customers.Interface, Sendable {
        public protocol Interface {
            var me: MedusaContracts.API.Store.Customers.Me { get }
            func create(
                _ query: MedusaContracts.API.Store.Customers.Request.CreateQuery,
                _ headers: MedusaContracts.API.Store.Customers.Request.CreateHeaders,
                _ request: MedusaContracts.API.Store.Customers.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.StoreCustomerResponse
        }
    }
}

extension MedusaContracts.API.Store.Customers: HTTP.Interface {}

extension MedusaContracts.API.Store.Customers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "store/customers"
        HTTP.Query.form(MedusaContracts.API.Store.Customers.Request.CreateQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Customers.Request.CreateHeaders.self)
        HTTP.Body.json(MedusaContracts.API.Store.Customers.Request.Create.self)
    }
}

extension MedusaContracts.API.Store.Customers {
    public enum Request {}
}

extension MedusaContracts.API.Store.Customers.Request {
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

extension MedusaContracts.API.Store.Customers.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Customers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var companyName: String?
        public var firstName: String?
        public var lastName: String?
        public var phone: String?
        public var metadata: JSON?

        public init(email: Coder::Coder.Text<Email::Email.Address>? = nil, companyName: String? = nil, firstName: String? = nil, lastName: String? = nil, phone: String? = nil, metadata: JSON? = nil) {
            self.email = email
            self.companyName = companyName
            self.firstName = firstName
            self.lastName = lastName
            self.phone = phone
            self.metadata = metadata
        }
    }
}

extension MedusaContracts.API.Store.Customers.Request.CreateHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Customers.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}
