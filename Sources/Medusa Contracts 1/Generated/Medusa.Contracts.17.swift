import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

extension MedusaContracts1.Admin.Customers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Addresses: Addresses.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery) async throws(Medusa.Failure) -> MedusaContracts1.Admin.Customers.Addresses.Reply.List
            func create(
                id: String,
                _ query: MedusaContracts1.Admin.Customers.Addresses.Request.CreateQuery,
                _ request: MedusaContracts1.Admin.Customers.Addresses.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminCustomerResponse
            func get(id: String, addressId: String, _ query: MedusaContracts1.Admin.Customers.Addresses.Request.GetQuery) async throws(Medusa.Failure) -> Medusa.AdminCustomerAddressResponse
            func update(
                id: String,
                addressId: String,
                _ query: MedusaContracts1.Admin.Customers.Addresses.Request.UpdateQuery,
                _ request: MedusaContracts1.Admin.Customers.Addresses.Request.Update
            ) async throws(Medusa.Failure) -> Medusa.AdminCustomerResponse
            func delete(
                id: String,
                addressId: String,
                _ query: MedusaContracts1.Admin.Customers.Addresses.Request.DeleteQuery
            ) async throws(Medusa.Failure) -> MedusaContracts1.Admin.Customers.Addresses.Reply.Delete
        }
    }
}

extension MedusaContracts1.Admin.Customers.Addresses: HTTP.Interface {}

extension MedusaContracts1.Admin.Customers.Addresses.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/customers"
        \.id
        "addresses"
        HTTP.Query.form(MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.self)
    }
}

extension MedusaContracts1.Admin.Customers.Addresses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/customers"
        \.id
        "addresses"
        HTTP.Query.form(MedusaContracts1.Admin.Customers.Addresses.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts1.Admin.Customers.Addresses.Request.Create.self)
    }
}

extension MedusaContracts1.Admin.Customers.Addresses.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/customers"
        \.id
        "addresses"
        \.addressId
        HTTP.Query.form(MedusaContracts1.Admin.Customers.Addresses.Request.GetQuery.self)
    }
}

extension MedusaContracts1.Admin.Customers.Addresses.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/customers"
        \.id
        "addresses"
        \.addressId
        HTTP.Query.form(MedusaContracts1.Admin.Customers.Addresses.Request.UpdateQuery.self)
        HTTP.Body.json(MedusaContracts1.Admin.Customers.Addresses.Request.Update.self)
    }
}

extension MedusaContracts1.Admin.Customers.Addresses.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/customers"
        \.id
        "addresses"
        \.addressId
        HTTP.Query.form(MedusaContracts1.Admin.Customers.Addresses.Request.DeleteQuery.self)
    }
}

extension MedusaContracts1.Admin.Customers.Addresses {
    public enum Request {}
}

extension MedusaContracts1.Admin.Customers.Addresses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var q: String?
        public var company: MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.Company?
        public var city: MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.City?
        public var countryCode: MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.CountryCode?
        public var province: MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.Province?
        public var postalCode: MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.PostalCode?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        public var withDeleted: Bool?

        public init(
            fields: String? = nil,
            offset: Double? = nil,
            limit: Double? = nil,
            order: String? = nil,
            q: String? = nil,
            company: MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.Company? = nil,
            city: MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.City? = nil,
            countryCode: MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.CountryCode? = nil,
            province: MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.Province? = nil,
            postalCode: MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.PostalCode? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            withDeleted: Bool? = nil
        ) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.q = q
            self.company = company
            self.city = city
            self.countryCode = countryCode
            self.province = province
            self.postalCode = postalCode
            self.and = and
            self.or = or
            self.withDeleted = withDeleted
        }
    }
}

extension MedusaContracts1.Admin.Customers.Addresses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts1.Admin.Customers.Addresses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var addressName: String
        public var company: String
        public var firstName: String
        public var lastName: String
        @Named("address_1")
        public var address1: String
        @Named("address_2")
        public var address2: String
        public var city: String
        public var countryCode: String
        public var province: String
        public var postalCode: String
        public var phone: String
        public var metadata: JSON
        public var isDefaultShipping: Bool?
        public var isDefaultBilling: Bool?
        public var additionalData: JSON?

        public init(
            addressName: String,
            company: String,
            firstName: String,
            lastName: String,
            address1: String,
            address2: String,
            city: String,
            countryCode: String,
            province: String,
            postalCode: String,
            phone: String,
            metadata: JSON,
            isDefaultShipping: Bool? = nil,
            isDefaultBilling: Bool? = nil,
            additionalData: JSON? = nil
        ) {
            self.addressName = addressName
            self.company = company
            self.firstName = firstName
            self.lastName = lastName
            self.address1 = address1
            self.address2 = address2
            self.city = city
            self.countryCode = countryCode
            self.province = province
            self.postalCode = postalCode
            self.phone = phone
            self.metadata = metadata
            self.isDefaultShipping = isDefaultShipping
            self.isDefaultBilling = isDefaultBilling
            self.additionalData = additionalData
        }
    }
}

extension MedusaContracts1.Admin.Customers.Addresses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts1.Admin.Customers.Addresses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts1.Admin.Customers.Addresses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var addressName: String
        public var company: String
        public var firstName: String
        public var lastName: String
        @Named("address_1")
        public var address1: String
        @Named("address_2")
        public var address2: String
        public var city: String
        public var countryCode: String
        public var province: String
        public var postalCode: String
        public var phone: String
        public var metadata: JSON
        public var isDefaultShipping: Bool?
        public var isDefaultBilling: Bool?
        public var additionalData: JSON?

        public init(
            addressName: String,
            company: String,
            firstName: String,
            lastName: String,
            address1: String,
            address2: String,
            city: String,
            countryCode: String,
            province: String,
            postalCode: String,
            phone: String,
            metadata: JSON,
            isDefaultShipping: Bool? = nil,
            isDefaultBilling: Bool? = nil,
            additionalData: JSON? = nil
        ) {
            self.addressName = addressName
            self.company = company
            self.firstName = firstName
            self.lastName = lastName
            self.address1 = address1
            self.address2 = address2
            self.city = city
            self.countryCode = countryCode
            self.province = province
            self.postalCode = postalCode
            self.phone = phone
            self.metadata = metadata
            self.isDefaultShipping = isDefaultShipping
            self.isDefaultBilling = isDefaultBilling
            self.additionalData = additionalData
        }
    }
}

extension MedusaContracts1.Admin.Customers.Addresses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts1.Admin.Customers.Addresses {
    public enum Reply {}
}

extension MedusaContracts1.Admin.Customers.Addresses.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var addresses: [Medusa.AdminCustomerAddress]

        public init(limit: Double, offset: Double, count: Double, addresses: [Medusa.AdminCustomerAddress]) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.addresses = addresses
        }
    }
}

extension MedusaContracts1.Admin.Customers.Addresses.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool
        public var parent: Medusa.AdminCustomer?

        public init(id: String, object: String, deleted: Bool, parent: Medusa.AdminCustomer? = nil) {
            self.id = id
            self.object = object
            self.deleted = deleted
            self.parent = parent
        }
    }
}

extension MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.Company {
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

extension MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.City {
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

extension MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.CountryCode {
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

extension MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.Province {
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

extension MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.PostalCode {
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

extension MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery {
    public indirect enum Company: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery {
    public indirect enum City: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery {
    public indirect enum CountryCode: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery {
    public indirect enum Province: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery {
    public indirect enum PostalCode: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
