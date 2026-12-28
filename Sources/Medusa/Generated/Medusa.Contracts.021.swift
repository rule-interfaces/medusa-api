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

extension MedusaContracts.API.Store.Customers.Me {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Addresses: Addresses.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListQuery,
                _ headers: MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListHeaders
            ) async throws(Medusa.Failure) -> Medusa.StoreCustomerAddressListResponse
            func create(
                _ query: MedusaContracts.API.Store.Customers.Me.Addresses.Request.CreateQuery,
                _ headers: MedusaContracts.API.Store.Customers.Me.Addresses.Request.CreateHeaders,
                _ request: MedusaContracts.API.Store.Customers.Me.Addresses.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.StoreCustomerResponse
            func get(
                addressId: String,
                _ query: MedusaContracts.API.Store.Customers.Me.Addresses.Request.GetQuery,
                _ headers: MedusaContracts.API.Store.Customers.Me.Addresses.Request.GetHeaders
            ) async throws(Medusa.Failure) -> Medusa.StoreCustomerAddressResponse
            func update(
                addressId: String,
                _ query: MedusaContracts.API.Store.Customers.Me.Addresses.Request.UpdateQuery,
                _ headers: MedusaContracts.API.Store.Customers.Me.Addresses.Request.UpdateHeaders,
                _ request: MedusaContracts.API.Store.Customers.Me.Addresses.Request.Update
            ) async throws(Medusa.Failure) -> Medusa.StoreCustomerResponse
            func delete(
                addressId: String,
                _ query: MedusaContracts.API.Store.Customers.Me.Addresses.Request.DeleteQuery,
                _ headers: MedusaContracts.API.Store.Customers.Me.Addresses.Request.DeleteHeaders
            ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Customers.Me.Addresses.Reply.Delete
        }
    }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses: HTTP.Interface {}

extension MedusaContracts.API.Store.Customers.Me.Addresses.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "store/customers/me/addresses"
        HTTP.Query.form(MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListHeaders.self)
    }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "store/customers/me/addresses"
        HTTP.Query.form(MedusaContracts.API.Store.Customers.Me.Addresses.Request.CreateQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Customers.Me.Addresses.Request.CreateHeaders.self)
        HTTP.Body.json(MedusaContracts.API.Store.Customers.Me.Addresses.Request.Create.self)
    }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "store/customers/me/addresses"
        \.addressId
        HTTP.Query.form(MedusaContracts.API.Store.Customers.Me.Addresses.Request.GetQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Customers.Me.Addresses.Request.GetHeaders.self)
    }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "store/customers/me/addresses"
        \.addressId
        HTTP.Query.form(MedusaContracts.API.Store.Customers.Me.Addresses.Request.UpdateQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Customers.Me.Addresses.Request.UpdateHeaders.self)
        HTTP.Body.json(MedusaContracts.API.Store.Customers.Me.Addresses.Request.Update.self)
    }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "store/customers/me/addresses"
        \.addressId
        HTTP.Query.form(MedusaContracts.API.Store.Customers.Me.Addresses.Request.DeleteQuery.self)
        HTTP.Header.record(MedusaContracts.API.Store.Customers.Me.Addresses.Request.DeleteHeaders.self)
    }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses {
    public enum Request {}
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var city: MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListQuery.City?
        public var postalCode: MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListQuery.PostalCode?
        public var countryCode: MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListQuery.CountryCode?
        public var q: String?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        public var locale: String?
        public var limit: Double?
        public var offset: Double?
        public var order: String?
        public var withDeleted: Bool?
        public var fields: String?

        public init(
            city: MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListQuery.City? = nil,
            postalCode: MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListQuery.PostalCode? = nil,
            countryCode: MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListQuery.CountryCode? = nil,
            q: String? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            locale: String? = nil,
            limit: Double? = nil,
            offset: Double? = nil,
            order: String? = nil,
            withDeleted: Bool? = nil,
            fields: String? = nil
        ) {
            self.city = city
            self.postalCode = postalCode
            self.countryCode = countryCode
            self.q = q
            self.and = and
            self.or = or
            self.locale = locale
            self.limit = limit
            self.offset = offset
            self.order = order
            self.withDeleted = withDeleted
            self.fields = fields
        }
    }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request {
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

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var firstName: String?
        public var lastName: String?
        public var phone: String?
        public var company: String?
        @Named("address_1")
        public var address1: String?
        @Named("address_2")
        public var address2: String?
        public var city: String?
        public var countryCode: String?
        public var province: String?
        public var postalCode: String?
        public var addressName: String?
        public var isDefaultShipping: Bool?
        public var isDefaultBilling: Bool?
        public var metadata: JSON?

        public init(
            firstName: String? = nil,
            lastName: String? = nil,
            phone: String? = nil,
            company: String? = nil,
            address1: String? = nil,
            address2: String? = nil,
            city: String? = nil,
            countryCode: String? = nil,
            province: String? = nil,
            postalCode: String? = nil,
            addressName: String? = nil,
            isDefaultShipping: Bool? = nil,
            isDefaultBilling: Bool? = nil,
            metadata: JSON? = nil
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.phone = phone
            self.company = company
            self.address1 = address1
            self.address2 = address2
            self.city = city
            self.countryCode = countryCode
            self.province = province
            self.postalCode = postalCode
            self.addressName = addressName
            self.isDefaultShipping = isDefaultShipping
            self.isDefaultBilling = isDefaultBilling
            self.metadata = metadata
        }
    }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request {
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

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request {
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

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var firstName: String?
        public var lastName: String?
        public var phone: String?
        public var company: String?
        @Named("address_1")
        public var address1: String?
        @Named("address_2")
        public var address2: String?
        public var city: String?
        public var countryCode: String?
        public var province: String?
        public var postalCode: String?
        public var addressName: String?
        public var isDefaultShipping: Bool?
        public var isDefaultBilling: Bool?
        public var metadata: JSON?

        public init(
            firstName: String? = nil,
            lastName: String? = nil,
            phone: String? = nil,
            company: String? = nil,
            address1: String? = nil,
            address2: String? = nil,
            city: String? = nil,
            countryCode: String? = nil,
            province: String? = nil,
            postalCode: String? = nil,
            addressName: String? = nil,
            isDefaultShipping: Bool? = nil,
            isDefaultBilling: Bool? = nil,
            metadata: JSON? = nil
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.phone = phone
            self.company = company
            self.address1 = address1
            self.address2 = address2
            self.city = city
            self.countryCode = countryCode
            self.province = province
            self.postalCode = postalCode
            self.addressName = addressName
            self.isDefaultShipping = isDefaultShipping
            self.isDefaultBilling = isDefaultBilling
            self.metadata = metadata
        }
    }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request {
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

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses {
    public enum Reply {}
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool
        public var parent: Medusa.StoreCustomer?

        public init(id: String, object: String, deleted: Bool, parent: Medusa.StoreCustomer? = nil) {
            self.id = id
            self.object = object
            self.deleted = deleted
            self.parent = parent
        }
    }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListQuery.City {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListQuery.PostalCode {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListQuery.CountryCode {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListQuery {
    public indirect enum City: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListQuery {
    public indirect enum PostalCode: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListQuery {
    public indirect enum CountryCode: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request.CreateHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request.GetHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request.UpdateHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request.DeleteHeaders {
    public static var names: [String] { ["x-medusa-locale"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xMedusaLocale: values.xMedusaLocale)
    }

    public var values: Values { .init(xMedusaLocale: xMedusaLocale) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MedusaContracts.API.Store.Customers.Me.Addresses.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-medusa-locale")
        public var xMedusaLocale: String?

        public init(xMedusaLocale: String? = nil) {
            self.xMedusaLocale = xMedusaLocale
        }
    }
}
