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

extension MedusaContracts5.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StockLocations: StockLocations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MedusaContracts5.Admin.StockLocations.Request.ListQuery) async throws(Medusa.Failure) -> Medusa.AdminStockLocationListResponse
            func create(
                _ query: MedusaContracts5.Admin.StockLocations.Request.CreateQuery,
                _ request: MedusaContracts5.Admin.StockLocations.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminStockLocationResponse
            func get(id: String, _ query: MedusaContracts5.Admin.StockLocations.Request.GetQuery) async throws(Medusa.Failure) -> Medusa.AdminStockLocationResponse
            func update(
                id: String,
                _ query: MedusaContracts5.Admin.StockLocations.Request.UpdateQuery,
                _ request: MedusaContracts5.Admin.StockLocations.Request.Update
            ) async throws(Medusa.Failure) -> Medusa.AdminStockLocationResponse
            func delete(id: String) async throws(Medusa.Failure) -> Medusa.AdminStockLocationDeleteResponse
            func fulfillmentProviders(
                id: String,
                _ query: MedusaContracts5.Admin.StockLocations.Request.FulfillmentProvidersQuery,
                _ request: MedusaContracts5.Admin.StockLocations.Request.FulfillmentProviders
            ) async throws(Medusa.Failure) -> Medusa.AdminStockLocationResponse
            func fulfillmentSets(
                id: String,
                _ query: MedusaContracts5.Admin.StockLocations.Request.FulfillmentSetsQuery,
                _ request: MedusaContracts5.Admin.StockLocations.Request.FulfillmentSets
            ) async throws(Medusa.Failure) -> Medusa.AdminStockLocationResponse
            func salesChannels(
                id: String,
                _ query: MedusaContracts5.Admin.StockLocations.Request.SalesChannelsQuery,
                _ request: MedusaContracts5.Admin.StockLocations.Request.SalesChannels
            ) async throws(Medusa.Failure) -> Medusa.AdminStockLocationResponse
        }
    }
}

extension MedusaContracts5.Admin.StockLocations: HTTP.Interface {}

extension MedusaContracts5.Admin.StockLocations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/stock-locations"
        HTTP.Query.form(MedusaContracts5.Admin.StockLocations.Request.ListQuery.self)
    }
}

extension MedusaContracts5.Admin.StockLocations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/stock-locations"
        HTTP.Query.form(MedusaContracts5.Admin.StockLocations.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts5.Admin.StockLocations.Request.Create.self)
    }
}

extension MedusaContracts5.Admin.StockLocations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/stock-locations"
        \.id
        HTTP.Query.form(MedusaContracts5.Admin.StockLocations.Request.GetQuery.self)
    }
}

extension MedusaContracts5.Admin.StockLocations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/stock-locations"
        \.id
        HTTP.Query.form(MedusaContracts5.Admin.StockLocations.Request.UpdateQuery.self)
        HTTP.Body.json(MedusaContracts5.Admin.StockLocations.Request.Update.self)
    }
}

extension MedusaContracts5.Admin.StockLocations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/stock-locations"
        \.id
    }
}

extension MedusaContracts5.Admin.StockLocations.FulfillmentProviders: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/stock-locations"
        \.id
        "fulfillment-providers"
        HTTP.Query.form(MedusaContracts5.Admin.StockLocations.Request.FulfillmentProvidersQuery.self)
        HTTP.Body.json(MedusaContracts5.Admin.StockLocations.Request.FulfillmentProviders.self)
    }
}

extension MedusaContracts5.Admin.StockLocations.FulfillmentSets: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/stock-locations"
        \.id
        "fulfillment-sets"
        HTTP.Query.form(MedusaContracts5.Admin.StockLocations.Request.FulfillmentSetsQuery.self)
        HTTP.Body.json(MedusaContracts5.Admin.StockLocations.Request.FulfillmentSets.self)
    }
}

extension MedusaContracts5.Admin.StockLocations.SalesChannels: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/stock-locations"
        \.id
        "sales-channels"
        HTTP.Query.form(MedusaContracts5.Admin.StockLocations.Request.SalesChannelsQuery.self)
        HTTP.Body.json(MedusaContracts5.Admin.StockLocations.Request.SalesChannels.self)
    }
}

extension MedusaContracts5.Admin.StockLocations {
    public enum Request {}
}

extension MedusaContracts5.Admin.StockLocations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var q: String?
        public var id: MedusaContracts5.Admin.StockLocations.Request.ListQuery.Id?
        public var name: MedusaContracts5.Admin.StockLocations.Request.ListQuery.Name?
        public var addressId: MedusaContracts5.Admin.StockLocations.Request.ListQuery.AddressId?
        public var salesChannelId: MedusaContracts5.Admin.StockLocations.Request.ListQuery.SalesChannelId?
        public var createdAt: MedusaContracts5.Admin.StockLocations.Request.ListQuery.CreatedAt?
        public var updatedAt: MedusaContracts5.Admin.StockLocations.Request.ListQuery.UpdatedAt?
        public var deletedAt: MedusaContracts5.Admin.StockLocations.Request.ListQuery.DeletedAt?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        public var withDeleted: Bool?

        @inline(never)
        public init(
            fields: String? = nil,
            offset: Double? = nil,
            limit: Double? = nil,
            order: String? = nil,
            q: String? = nil,
            id: MedusaContracts5.Admin.StockLocations.Request.ListQuery.Id? = nil,
            name: MedusaContracts5.Admin.StockLocations.Request.ListQuery.Name? = nil,
            addressId: MedusaContracts5.Admin.StockLocations.Request.ListQuery.AddressId? = nil,
            salesChannelId: MedusaContracts5.Admin.StockLocations.Request.ListQuery.SalesChannelId? = nil,
            createdAt: MedusaContracts5.Admin.StockLocations.Request.ListQuery.CreatedAt? = nil,
            updatedAt: MedusaContracts5.Admin.StockLocations.Request.ListQuery.UpdatedAt? = nil,
            deletedAt: MedusaContracts5.Admin.StockLocations.Request.ListQuery.DeletedAt? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            withDeleted: Bool? = nil
        ) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.q = q
            self.id = id
            self.name = name
            self.addressId = addressId
            self.salesChannelId = salesChannelId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.and = and
            self.or = or
            self.withDeleted = withDeleted
        }
    }
}

extension MedusaContracts5.Admin.StockLocations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts5.Admin.StockLocations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var addressId: String?
        public var address: Medusa.AdminUpsertStockLocationAddress?
        public var metadata: JSON?

        public init(name: String, addressId: String? = nil, address: Medusa.AdminUpsertStockLocationAddress? = nil, metadata: JSON? = nil) {
            self.name = name
            self.addressId = addressId
            self.address = address
            self.metadata = metadata
        }
    }
}

extension MedusaContracts5.Admin.StockLocations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts5.Admin.StockLocations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts5.Admin.StockLocations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var address: Medusa.AdminUpsertStockLocationAddress?
        public var addressId: String?
        public var metadata: JSON?

        public init(name: String? = nil, address: Medusa.AdminUpsertStockLocationAddress? = nil, addressId: String? = nil, metadata: JSON? = nil) {
            self.name = name
            self.address = address
            self.addressId = addressId
            self.metadata = metadata
        }
    }
}

extension MedusaContracts5.Admin.StockLocations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct FulfillmentProvidersQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts5.Admin.StockLocations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentProviders: Hashable, Sendable, JSON.Coded {
        public var add: [String]?
        public var remove: [String]?

        public init(add: [String]? = nil, remove: [String]? = nil) {
            self.add = add
            self.remove = remove
        }
    }
}

extension MedusaContracts5.Admin.StockLocations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct FulfillmentSetsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts5.Admin.StockLocations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentSets: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String

        public init(name: String, type: String) {
            self.name = name
            self.type = type
        }
    }
}

extension MedusaContracts5.Admin.StockLocations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SalesChannelsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts5.Admin.StockLocations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SalesChannels: Hashable, Sendable, JSON.Coded {
        public var add: [String]?
        public var remove: [String]?

        public init(add: [String]? = nil, remove: [String]? = nil) {
            self.add = add
            self.remove = remove
        }
    }
}

extension MedusaContracts5.Admin.StockLocations.Request.ListQuery.Id {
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

extension MedusaContracts5.Admin.StockLocations.Request.ListQuery.Name {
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

extension MedusaContracts5.Admin.StockLocations.Request.ListQuery.AddressId {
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

extension MedusaContracts5.Admin.StockLocations.Request.ListQuery.SalesChannelId {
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

extension MedusaContracts5.Admin.StockLocations.Request.ListQuery.CreatedAt.Eq {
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

extension MedusaContracts5.Admin.StockLocations.Request.ListQuery.CreatedAt.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .object(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts5.Admin.StockLocations.Request.ListQuery.CreatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.StockLocations.Request.ListQuery.CreatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts5.Admin.StockLocations.Request.ListQuery.UpdatedAt.Eq {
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

extension MedusaContracts5.Admin.StockLocations.Request.ListQuery.UpdatedAt.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .object(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts5.Admin.StockLocations.Request.ListQuery.UpdatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.StockLocations.Request.ListQuery.UpdatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts5.Admin.StockLocations.Request.ListQuery.DeletedAt.Eq {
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

extension MedusaContracts5.Admin.StockLocations.Request.ListQuery.DeletedAt.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .object(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts5.Admin.StockLocations.Request.ListQuery.DeletedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.StockLocations.Request.ListQuery.DeletedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts5.Admin.StockLocations.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.StockLocations.Request.ListQuery {
    public indirect enum Name: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.StockLocations.Request.ListQuery {
    public indirect enum AddressId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.StockLocations.Request.ListQuery {
    public indirect enum SalesChannelId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.StockLocations.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts5.Admin.StockLocations.Request.ListQuery.CreatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts5.Admin.StockLocations.Request.ListQuery.CreatedAt.Not?
        @Named("$gt")
        public var gt: String?
        @Named("$gte")
        public var gte: String?
        @Named("$lt")
        public var lt: String?
        @Named("$lte")
        public var lte: String?
        @Named("$like")
        public var like: String?
        @Named("$re")
        public var re: String?
        @Named("$ilike")
        public var ilike: String?
        @Named("$fulltext")
        public var fulltext: String?
        @Named("$overlap")
        public var overlap: [String]?
        @Named("$contains")
        public var contains: [String]?
        @Named("$contained")
        public var contained: [String]?
        @Named("$exists")
        public var exists: Bool?

        public init(
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            eq: MedusaContracts5.Admin.StockLocations.Request.ListQuery.CreatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts5.Admin.StockLocations.Request.ListQuery.CreatedAt.Not? = nil,
            gt: String? = nil,
            gte: String? = nil,
            lt: String? = nil,
            lte: String? = nil,
            like: String? = nil,
            re: String? = nil,
            ilike: String? = nil,
            fulltext: String? = nil,
            overlap: [String]? = nil,
            contains: [String]? = nil,
            contained: [String]? = nil,
            exists: Bool? = nil
        ) {
            self.and = and
            self.or = or
            self.eq = eq
            self.ne = ne
            self.`in` = `in`
            self.nin = nin
            self.not = not
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
            self.like = like
            self.re = re
            self.ilike = ilike
            self.fulltext = fulltext
            self.overlap = overlap
            self.contains = contains
            self.contained = contained
            self.exists = exists
        }
    }
}

extension MedusaContracts5.Admin.StockLocations.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts5.Admin.StockLocations.Request.ListQuery.UpdatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts5.Admin.StockLocations.Request.ListQuery.UpdatedAt.Not?
        @Named("$gt")
        public var gt: String?
        @Named("$gte")
        public var gte: String?
        @Named("$lt")
        public var lt: String?
        @Named("$lte")
        public var lte: String?
        @Named("$like")
        public var like: String?
        @Named("$re")
        public var re: String?
        @Named("$ilike")
        public var ilike: String?
        @Named("$fulltext")
        public var fulltext: String?
        @Named("$overlap")
        public var overlap: [String]?
        @Named("$contains")
        public var contains: [String]?
        @Named("$contained")
        public var contained: [String]?
        @Named("$exists")
        public var exists: Bool?

        public init(
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            eq: MedusaContracts5.Admin.StockLocations.Request.ListQuery.UpdatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts5.Admin.StockLocations.Request.ListQuery.UpdatedAt.Not? = nil,
            gt: String? = nil,
            gte: String? = nil,
            lt: String? = nil,
            lte: String? = nil,
            like: String? = nil,
            re: String? = nil,
            ilike: String? = nil,
            fulltext: String? = nil,
            overlap: [String]? = nil,
            contains: [String]? = nil,
            contained: [String]? = nil,
            exists: Bool? = nil
        ) {
            self.and = and
            self.or = or
            self.eq = eq
            self.ne = ne
            self.`in` = `in`
            self.nin = nin
            self.not = not
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
            self.like = like
            self.re = re
            self.ilike = ilike
            self.fulltext = fulltext
            self.overlap = overlap
            self.contains = contains
            self.contained = contained
            self.exists = exists
        }
    }
}

extension MedusaContracts5.Admin.StockLocations.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeletedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts5.Admin.StockLocations.Request.ListQuery.DeletedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts5.Admin.StockLocations.Request.ListQuery.DeletedAt.Not?
        @Named("$gt")
        public var gt: String?
        @Named("$gte")
        public var gte: String?
        @Named("$lt")
        public var lt: String?
        @Named("$lte")
        public var lte: String?
        @Named("$like")
        public var like: String?
        @Named("$re")
        public var re: String?
        @Named("$ilike")
        public var ilike: String?
        @Named("$fulltext")
        public var fulltext: String?
        @Named("$overlap")
        public var overlap: [String]?
        @Named("$contains")
        public var contains: [String]?
        @Named("$contained")
        public var contained: [String]?
        @Named("$exists")
        public var exists: Bool?

        public init(
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            eq: MedusaContracts5.Admin.StockLocations.Request.ListQuery.DeletedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts5.Admin.StockLocations.Request.ListQuery.DeletedAt.Not? = nil,
            gt: String? = nil,
            gte: String? = nil,
            lt: String? = nil,
            lte: String? = nil,
            like: String? = nil,
            re: String? = nil,
            ilike: String? = nil,
            fulltext: String? = nil,
            overlap: [String]? = nil,
            contains: [String]? = nil,
            contained: [String]? = nil,
            exists: Bool? = nil
        ) {
            self.and = and
            self.or = or
            self.eq = eq
            self.ne = ne
            self.`in` = `in`
            self.nin = nin
            self.not = not
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
            self.like = like
            self.re = re
            self.ilike = ilike
            self.fulltext = fulltext
            self.overlap = overlap
            self.contains = contains
            self.contained = contained
            self.exists = exists
        }
    }
}
