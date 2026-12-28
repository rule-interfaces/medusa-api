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

extension MedusaContracts3.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PricePreferences: PricePreferences.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MedusaContracts3.Admin.PricePreferences.Request.ListQuery) async throws(Medusa.Failure) -> Medusa.AdminPricePreferenceListResponse
            func create(
                _ query: MedusaContracts3.Admin.PricePreferences.Request.CreateQuery,
                _ request: MedusaContracts3.Admin.PricePreferences.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminPricePreferenceResponse
            func get(id: String, _ query: MedusaContracts3.Admin.PricePreferences.Request.GetQuery) async throws(Medusa.Failure) -> Medusa.AdminPricePreferenceResponse
            func update(
                id: String,
                _ query: MedusaContracts3.Admin.PricePreferences.Request.UpdateQuery,
                _ request: MedusaContracts3.Admin.PricePreferences.Request.Update
            ) async throws(Medusa.Failure) -> Medusa.AdminPricePreferenceResponse
            func delete(id: String) async throws(Medusa.Failure) -> Medusa.AdminPricePreferenceDeleteResponse
        }
    }
}

extension MedusaContracts3.Admin.PricePreferences: HTTP.Interface {}

extension MedusaContracts3.Admin.PricePreferences.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/price-preferences"
        HTTP.Query.form(MedusaContracts3.Admin.PricePreferences.Request.ListQuery.self)
    }
}

extension MedusaContracts3.Admin.PricePreferences.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/price-preferences"
        HTTP.Query.form(MedusaContracts3.Admin.PricePreferences.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts3.Admin.PricePreferences.Request.Create.self)
    }
}

extension MedusaContracts3.Admin.PricePreferences.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/price-preferences"
        \.id
        HTTP.Query.form(MedusaContracts3.Admin.PricePreferences.Request.GetQuery.self)
    }
}

extension MedusaContracts3.Admin.PricePreferences.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/price-preferences"
        \.id
        HTTP.Query.form(MedusaContracts3.Admin.PricePreferences.Request.UpdateQuery.self)
        HTTP.Body.json(MedusaContracts3.Admin.PricePreferences.Request.Update.self)
    }
}

extension MedusaContracts3.Admin.PricePreferences.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/price-preferences"
        \.id
    }
}

extension MedusaContracts3.Admin.PricePreferences {
    public enum Request {}
}

extension MedusaContracts3.Admin.PricePreferences.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var id: MedusaContracts3.Admin.PricePreferences.Request.ListQuery.Id?
        public var attribute: MedusaContracts3.Admin.PricePreferences.Request.ListQuery.Attribute?
        public var value: MedusaContracts3.Admin.PricePreferences.Request.ListQuery.Value?
        public var q: String?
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
            id: MedusaContracts3.Admin.PricePreferences.Request.ListQuery.Id? = nil,
            attribute: MedusaContracts3.Admin.PricePreferences.Request.ListQuery.Attribute? = nil,
            value: MedusaContracts3.Admin.PricePreferences.Request.ListQuery.Value? = nil,
            q: String? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            withDeleted: Bool? = nil
        ) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.id = id
            self.attribute = attribute
            self.value = value
            self.q = q
            self.and = and
            self.or = or
            self.withDeleted = withDeleted
        }
    }
}

extension MedusaContracts3.Admin.PricePreferences.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts3.Admin.PricePreferences.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var value: String
        public var isTaxInclusive: Bool?

        public init(attribute: String, value: String, isTaxInclusive: Bool? = nil) {
            self.attribute = attribute
            self.value = value
            self.isTaxInclusive = isTaxInclusive
        }
    }
}

extension MedusaContracts3.Admin.PricePreferences.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts3.Admin.PricePreferences.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts3.Admin.PricePreferences.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var attribute: String?
        public var value: String?
        public var isTaxInclusive: Bool?

        public init(attribute: String? = nil, value: String? = nil, isTaxInclusive: Bool? = nil) {
            self.attribute = attribute
            self.value = value
            self.isTaxInclusive = isTaxInclusive
        }
    }
}

extension MedusaContracts3.Admin.PricePreferences.Request.ListQuery.Id {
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

extension MedusaContracts3.Admin.PricePreferences.Request.ListQuery.Attribute {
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

extension MedusaContracts3.Admin.PricePreferences.Request.ListQuery.Value {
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

extension MedusaContracts3.Admin.PricePreferences.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.PricePreferences.Request.ListQuery {
    public indirect enum Attribute: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.PricePreferences.Request.ListQuery {
    public indirect enum Value: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
