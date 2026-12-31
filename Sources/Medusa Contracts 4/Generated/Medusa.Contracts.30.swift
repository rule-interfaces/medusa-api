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

extension MedusaContracts4.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ShippingOptions: ShippingOptions.Interface, Sendable {
        public protocol Interface {
            var rules: MedusaContracts4.Admin.ShippingOptions.Rules { get }
            func list(_ query: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery) async throws(Medusa.Failure) -> MedusaContracts4.Admin.ShippingOptions.Reply.List
            func create(
                _ query: MedusaContracts4.Admin.ShippingOptions.Request.CreateQuery,
                _ request: MedusaContracts4.Admin.ShippingOptions.Request.CreateBody
            ) async throws(Medusa.Failure) -> Medusa.AdminShippingOptionResponse
            func get(id: String, _ query: MedusaContracts4.Admin.ShippingOptions.Request.GetQuery) async throws(Medusa.Failure) -> Medusa.AdminShippingOptionResponse
            func update(
                id: String,
                _ query: MedusaContracts4.Admin.ShippingOptions.Request.UpdateQuery,
                _ request: MedusaContracts4.Admin.ShippingOptions.Request.Update
            ) async throws(Medusa.Failure) -> Medusa.AdminShippingOptionResponse
            func delete(id: String) async throws(Medusa.Failure) -> Medusa.AdminShippingOptionDeleteResponse
        }
    }
}

extension MedusaContracts4.Admin.ShippingOptions: HTTP.Interface {}

extension MedusaContracts4.Admin.ShippingOptions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/shipping-options"
        HTTP.Query.form(MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.self)
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/shipping-options"
        HTTP.Query.form(MedusaContracts4.Admin.ShippingOptions.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts4.Admin.ShippingOptions.Request.CreateBody.self)
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/shipping-options"
        \.id
        HTTP.Query.form(MedusaContracts4.Admin.ShippingOptions.Request.GetQuery.self)
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/shipping-options"
        \.id
        HTTP.Query.form(MedusaContracts4.Admin.ShippingOptions.Request.UpdateQuery.self)
        HTTP.Body.json(MedusaContracts4.Admin.ShippingOptions.Request.Update.self)
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/shipping-options"
        \.id
    }
}

extension MedusaContracts4.Admin.ShippingOptions {
    public enum Request {}
}

extension MedusaContracts4.Admin.ShippingOptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var id: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.Id?
        public var q: String?
        public var serviceZoneId: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.ServiceZoneId?
        public var shippingProfileId: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.ShippingProfileId?
        public var providerId: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.ProviderId?
        public var shippingOptionTypeId: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.ShippingOptionTypeId?
        public var createdAt: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.CreatedAt?
        public var updatedAt: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.UpdatedAt?
        public var deletedAt: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.DeletedAt?
        public var stockLocationId: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.StockLocationId?
        public var isReturn: Bool?
        public var adminOnly: Bool?
        public var withDeleted: Bool?

        @inline(never)
        public init(
            fields: String? = nil,
            offset: Double? = nil,
            limit: Double? = nil,
            order: String? = nil,
            id: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.Id? = nil,
            q: String? = nil,
            serviceZoneId: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.ServiceZoneId? = nil,
            shippingProfileId: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.ShippingProfileId? = nil,
            providerId: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.ProviderId? = nil,
            shippingOptionTypeId: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.ShippingOptionTypeId? = nil,
            createdAt: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.CreatedAt? = nil,
            updatedAt: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.UpdatedAt? = nil,
            deletedAt: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.DeletedAt? = nil,
            stockLocationId: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.StockLocationId? = nil,
            isReturn: Bool? = nil,
            adminOnly: Bool? = nil,
            withDeleted: Bool? = nil
        ) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.id = id
            self.q = q
            self.serviceZoneId = serviceZoneId
            self.shippingProfileId = shippingProfileId
            self.providerId = providerId
            self.shippingOptionTypeId = shippingOptionTypeId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.stockLocationId = stockLocationId
            self.isReturn = isReturn
            self.adminOnly = adminOnly
            self.withDeleted = withDeleted
        }
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case adminCreateFlatRateShippingOption(Medusa.AdminCreateFlatRateShippingOption)
        indirect case adminCreateCalculatedShippingOption(Medusa.AdminCreateCalculatedShippingOption)
        case other(JSON)
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var data: JSON?
        public var priceType: MedusaContracts4.Admin.ShippingOptions.Request.Update.PriceType?
        public var providerId: String?
        public var shippingProfileId: String?
        public var type: Medusa.AdminCreateShippingOptionType?
        public var typeId: String?
        public var prices: [MedusaContracts4.Admin.ShippingOptions.Request.Update.Prices]?
        public var rules: [MedusaContracts4.Admin.ShippingOptions.Request.Update.Rules]?
        public var metadata: JSON?

        public init(
            name: String? = nil,
            data: JSON? = nil,
            priceType: MedusaContracts4.Admin.ShippingOptions.Request.Update.PriceType? = nil,
            providerId: String? = nil,
            shippingProfileId: String? = nil,
            type: Medusa.AdminCreateShippingOptionType? = nil,
            typeId: String? = nil,
            prices: [MedusaContracts4.Admin.ShippingOptions.Request.Update.Prices]? = nil,
            rules: [MedusaContracts4.Admin.ShippingOptions.Request.Update.Rules]? = nil,
            metadata: JSON? = nil
        ) {
            self.name = name
            self.data = data
            self.priceType = priceType
            self.providerId = providerId
            self.shippingProfileId = shippingProfileId
            self.type = type
            self.typeId = typeId
            self.prices = prices
            self.rules = rules
            self.metadata = metadata
        }
    }
}

extension MedusaContracts4.Admin.ShippingOptions {
    public enum Reply {}
}

extension MedusaContracts4.Admin.ShippingOptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var shippingOptions: [JSON]

        public init(limit: Double, offset: Double, count: Double, shippingOptions: [JSON]) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.shippingOptions = shippingOptions
        }
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.Id {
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

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.ServiceZoneId {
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

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.ShippingProfileId {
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

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.ProviderId {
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

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.ShippingOptionTypeId {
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

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.CreatedAt.Eq {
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

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.CreatedAt.Not {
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

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.CreatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.CreatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.UpdatedAt.Eq {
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

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.UpdatedAt.Not {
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

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.UpdatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.UpdatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.DeletedAt.Eq {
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

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.DeletedAt.Not {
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

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.DeletedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.DeletedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.StockLocationId {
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

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery {
    public indirect enum ServiceZoneId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery {
    public indirect enum ShippingProfileId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery {
    public indirect enum ProviderId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery {
    public indirect enum ShippingOptionTypeId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.CreatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.CreatedAt.Not?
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
            eq: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.CreatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.CreatedAt.Not? = nil,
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

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.UpdatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.UpdatedAt.Not?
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
            eq: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.UpdatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.UpdatedAt.Not? = nil,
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

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeletedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.DeletedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.DeletedAt.Not?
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
            eq: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.DeletedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.DeletedAt.Not? = nil,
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

extension MedusaContracts4.Admin.ShippingOptions.Request.ListQuery {
    public indirect enum StockLocationId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Request.CreateBody {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["price_type", "prices", "name", "service_zone_id", "shipping_profile_id", "provider_id"]) {
                    return .adminCreateFlatRateShippingOption(try Medusa.AdminCreateFlatRateShippingOption.coder.parse(json: json))
                }
                if json.isObject && Medusa.has(json, ["price_type", "name", "service_zone_id", "shipping_profile_id", "provider_id"]) {
                    return .adminCreateCalculatedShippingOption(try Medusa.AdminCreateCalculatedShippingOption.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .adminCreateFlatRateShippingOption(let value): try Medusa.AdminCreateFlatRateShippingOption.coder.json(value)
                case .adminCreateCalculatedShippingOption(let value): try Medusa.AdminCreateCalculatedShippingOption.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Request.Update.PriceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "flat": .flat
            case "calculated": .calculated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flat: "flat"
        case .calculated: "calculated"
        case .other(let value): value
        }
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Request.Update.Prices {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .adminUpdateShippingOptionPriceWithCurrency(try Medusa.AdminUpdateShippingOptionPriceWithCurrency.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .adminUpdateShippingOptionPriceWithRegion(try Medusa.AdminUpdateShippingOptionPriceWithRegion.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .adminUpdateShippingOptionPriceWithCurrency(let value): try Medusa.AdminUpdateShippingOptionPriceWithCurrency.coder.json(value)
                case .adminUpdateShippingOptionPriceWithRegion(let value): try Medusa.AdminUpdateShippingOptionPriceWithRegion.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Request.Update.Rules {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["id", "operator", "attribute", "value"]) {
                    return .adminUpdateShippingOptionRule(try Medusa.AdminUpdateShippingOptionRule.coder.parse(json: json))
                }
                if json.isObject && Medusa.has(json, ["operator", "attribute", "value"]) { return .adminCreateShippingOptionRule(try Medusa.AdminCreateShippingOptionRule.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .adminCreateShippingOptionRule(let value): try Medusa.AdminCreateShippingOptionRule.coder.json(value)
                case .adminUpdateShippingOptionRule(let value): try Medusa.AdminUpdateShippingOptionRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Request.Update {
    public enum PriceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flat
        case calculated
        case other(String)
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Request.Update {
    public enum Prices: Hashable, Sendable, JSON.Coded {
        indirect case adminUpdateShippingOptionPriceWithCurrency(Medusa.AdminUpdateShippingOptionPriceWithCurrency)
        indirect case adminUpdateShippingOptionPriceWithRegion(Medusa.AdminUpdateShippingOptionPriceWithRegion)
        case other(JSON)
    }
}

extension MedusaContracts4.Admin.ShippingOptions.Request.Update {
    public enum Rules: Hashable, Sendable, JSON.Coded {
        indirect case adminCreateShippingOptionRule(Medusa.AdminCreateShippingOptionRule)
        indirect case adminUpdateShippingOptionRule(Medusa.AdminUpdateShippingOptionRule)
        case other(JSON)
    }
}
