public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

extension MedusaContracts3.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PriceLists: PriceLists.Interface, Sendable {
        public protocol Interface {
            var prices: MedusaContracts3.Admin.PriceLists.Prices { get }
            func list(_ query: MedusaContracts3.Admin.PriceLists.Request.ListQuery) async throws(Medusa.Failure) -> Medusa.AdminPriceListListResponse
            func create(
                _ query: MedusaContracts3.Admin.PriceLists.Request.CreateQuery,
                _ request: MedusaContracts3.Admin.PriceLists.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminPriceListResponse
            func get(id: String, _ query: MedusaContracts3.Admin.PriceLists.Request.GetQuery) async throws(Medusa.Failure) -> Medusa.AdminPriceListResponse
            func update(
                id: String,
                _ query: MedusaContracts3.Admin.PriceLists.Request.UpdateQuery,
                _ request: MedusaContracts3.Admin.PriceLists.Request.Update
            ) async throws(Medusa.Failure) -> Medusa.AdminPriceListResponse
            func delete(id: String) async throws(Medusa.Failure) -> Medusa.AdminPriceListDeleteResponse
            func products(
                id: String,
                _ query: MedusaContracts3.Admin.PriceLists.Request.ProductsQuery,
                _ request: MedusaContracts3.Admin.PriceLists.Request.Products
            ) async throws(Medusa.Failure) -> Medusa.AdminPriceListResponse
        }
    }
}

extension MedusaContracts3.Admin.PriceLists: HTTP.Interface {}

extension MedusaContracts3.Admin.PriceLists.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/price-lists"
        HTTP.Query.form(MedusaContracts3.Admin.PriceLists.Request.ListQuery.self)
    }
}

extension MedusaContracts3.Admin.PriceLists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/price-lists"
        HTTP.Query.form(MedusaContracts3.Admin.PriceLists.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts3.Admin.PriceLists.Request.Create.self)
    }
}

extension MedusaContracts3.Admin.PriceLists.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/price-lists"
        \.id
        HTTP.Query.form(MedusaContracts3.Admin.PriceLists.Request.GetQuery.self)
    }
}

extension MedusaContracts3.Admin.PriceLists.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/price-lists"
        \.id
        HTTP.Query.form(MedusaContracts3.Admin.PriceLists.Request.UpdateQuery.self)
        HTTP.Body.json(MedusaContracts3.Admin.PriceLists.Request.Update.self)
    }
}

extension MedusaContracts3.Admin.PriceLists.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/price-lists"
        \.id
    }
}

extension MedusaContracts3.Admin.PriceLists.Products: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/price-lists"
        \.id
        "products"
        HTTP.Query.form(MedusaContracts3.Admin.PriceLists.Request.ProductsQuery.self)
        HTTP.Body.json(MedusaContracts3.Admin.PriceLists.Request.Products.self)
    }
}

extension MedusaContracts3.Admin.PriceLists {
    public enum Request {}
}

extension MedusaContracts3.Admin.PriceLists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var q: String?
        public var id: MedusaContracts3.Admin.PriceLists.Request.ListQuery.Id?
        public var startsAt: MedusaContracts3.Admin.PriceLists.Request.ListQuery.StartsAt?
        public var endsAt: MedusaContracts3.Admin.PriceLists.Request.ListQuery.EndsAt?
        public var status: [MedusaContracts3.Admin.PriceLists.Request.ListQuery.Status]?
        public var rulesCount: [Double]?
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
            id: MedusaContracts3.Admin.PriceLists.Request.ListQuery.Id? = nil,
            startsAt: MedusaContracts3.Admin.PriceLists.Request.ListQuery.StartsAt? = nil,
            endsAt: MedusaContracts3.Admin.PriceLists.Request.ListQuery.EndsAt? = nil,
            status: [MedusaContracts3.Admin.PriceLists.Request.ListQuery.Status]? = nil,
            rulesCount: [Double]? = nil,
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
            self.startsAt = startsAt
            self.endsAt = endsAt
            self.status = status
            self.rulesCount = rulesCount
            self.and = and
            self.or = or
            self.withDeleted = withDeleted
        }
    }
}

extension MedusaContracts3.Admin.PriceLists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var q: String?
        public var id: MedusaContracts3.Admin.PriceLists.Request.CreateQuery.Id?
        public var startsAt: MedusaContracts3.Admin.PriceLists.Request.CreateQuery.StartsAt?
        public var endsAt: MedusaContracts3.Admin.PriceLists.Request.CreateQuery.EndsAt?
        public var status: [MedusaContracts3.Admin.PriceLists.Request.CreateQuery.Status]?
        public var rulesCount: [Double]?
        public var limit: Double?
        public var offset: Double?
        public var order: String?
        public var withDeleted: Bool?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?

        @inline(never)
        public init(
            fields: String? = nil,
            q: String? = nil,
            id: MedusaContracts3.Admin.PriceLists.Request.CreateQuery.Id? = nil,
            startsAt: MedusaContracts3.Admin.PriceLists.Request.CreateQuery.StartsAt? = nil,
            endsAt: MedusaContracts3.Admin.PriceLists.Request.CreateQuery.EndsAt? = nil,
            status: [MedusaContracts3.Admin.PriceLists.Request.CreateQuery.Status]? = nil,
            rulesCount: [Double]? = nil,
            limit: Double? = nil,
            offset: Double? = nil,
            order: String? = nil,
            withDeleted: Bool? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil
        ) {
            self.fields = fields
            self.q = q
            self.id = id
            self.startsAt = startsAt
            self.endsAt = endsAt
            self.status = status
            self.rulesCount = rulesCount
            self.limit = limit
            self.offset = offset
            self.order = order
            self.withDeleted = withDeleted
            self.and = and
            self.or = or
        }
    }
}

extension MedusaContracts3.Admin.PriceLists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var description: String
        public var startsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: MedusaContracts3.Admin.PriceLists.Request.Create.Status?
        public var type: MedusaContracts3.Admin.PriceLists.Request.Create.TypeValue?
        public var rules: JSON?
        public var prices: [Medusa.AdminCreatePriceListPrice]?
        public var metadata: JSON?

        public init(
            title: String,
            description: String,
            startsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: MedusaContracts3.Admin.PriceLists.Request.Create.Status? = nil,
            type: MedusaContracts3.Admin.PriceLists.Request.Create.TypeValue? = nil,
            rules: JSON? = nil,
            prices: [Medusa.AdminCreatePriceListPrice]? = nil,
            metadata: JSON? = nil
        ) {
            self.title = title
            self.description = description
            self.startsAt = startsAt
            self.endsAt = endsAt
            self.status = status
            self.type = type
            self.rules = rules
            self.prices = prices
            self.metadata = metadata
        }
    }
}

extension MedusaContracts3.Admin.PriceLists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts3.Admin.PriceLists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts3.Admin.PriceLists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var description: String?
        public var startsAt: String?
        public var endsAt: String?
        public var status: MedusaContracts3.Admin.PriceLists.Request.Update.Status?
        public var type: MedusaContracts3.Admin.PriceLists.Request.Update.TypeValue?
        public var rules: JSON?
        public var metadata: JSON?

        public init(
            title: String? = nil,
            description: String? = nil,
            startsAt: String? = nil,
            endsAt: String? = nil,
            status: MedusaContracts3.Admin.PriceLists.Request.Update.Status? = nil,
            type: MedusaContracts3.Admin.PriceLists.Request.Update.TypeValue? = nil,
            rules: JSON? = nil,
            metadata: JSON? = nil
        ) {
            self.title = title
            self.description = description
            self.startsAt = startsAt
            self.endsAt = endsAt
            self.status = status
            self.type = type
            self.rules = rules
            self.metadata = metadata
        }
    }
}

extension MedusaContracts3.Admin.PriceLists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ProductsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts3.Admin.PriceLists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Products: Hashable, Sendable, JSON.Coded {
        public var remove: [String]?

        public init(remove: [String]? = nil) {
            self.remove = remove
        }
    }
}

extension MedusaContracts3.Admin.PriceLists.Request.ListQuery.Id {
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

extension MedusaContracts3.Admin.PriceLists.Request.ListQuery.StartsAt.Eq {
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

extension MedusaContracts3.Admin.PriceLists.Request.ListQuery.StartsAt.Not {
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

extension MedusaContracts3.Admin.PriceLists.Request.ListQuery.StartsAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.PriceLists.Request.ListQuery.StartsAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts3.Admin.PriceLists.Request.ListQuery.EndsAt.Eq {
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

extension MedusaContracts3.Admin.PriceLists.Request.ListQuery.EndsAt.Not {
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

extension MedusaContracts3.Admin.PriceLists.Request.ListQuery.EndsAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.PriceLists.Request.ListQuery.EndsAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts3.Admin.PriceLists.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension MedusaContracts3.Admin.PriceLists.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.PriceLists.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct StartsAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts3.Admin.PriceLists.Request.ListQuery.StartsAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts3.Admin.PriceLists.Request.ListQuery.StartsAt.Not?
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
            eq: MedusaContracts3.Admin.PriceLists.Request.ListQuery.StartsAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts3.Admin.PriceLists.Request.ListQuery.StartsAt.Not? = nil,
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

extension MedusaContracts3.Admin.PriceLists.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct EndsAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts3.Admin.PriceLists.Request.ListQuery.EndsAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts3.Admin.PriceLists.Request.ListQuery.EndsAt.Not?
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
            eq: MedusaContracts3.Admin.PriceLists.Request.ListQuery.EndsAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts3.Admin.PriceLists.Request.ListQuery.EndsAt.Not? = nil,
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

extension MedusaContracts3.Admin.PriceLists.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case draft
    }
}

extension MedusaContracts3.Admin.PriceLists.Request.CreateQuery.Id {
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

extension MedusaContracts3.Admin.PriceLists.Request.CreateQuery.StartsAt.Eq {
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

extension MedusaContracts3.Admin.PriceLists.Request.CreateQuery.StartsAt.Not {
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

extension MedusaContracts3.Admin.PriceLists.Request.CreateQuery.StartsAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.PriceLists.Request.CreateQuery.StartsAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts3.Admin.PriceLists.Request.CreateQuery.EndsAt.Eq {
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

extension MedusaContracts3.Admin.PriceLists.Request.CreateQuery.EndsAt.Not {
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

extension MedusaContracts3.Admin.PriceLists.Request.CreateQuery.EndsAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.PriceLists.Request.CreateQuery.EndsAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts3.Admin.PriceLists.Request.CreateQuery.Status {
    public var description: String { rawValue }
}

extension MedusaContracts3.Admin.PriceLists.Request.CreateQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.PriceLists.Request.CreateQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct StartsAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts3.Admin.PriceLists.Request.CreateQuery.StartsAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts3.Admin.PriceLists.Request.CreateQuery.StartsAt.Not?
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
            eq: MedusaContracts3.Admin.PriceLists.Request.CreateQuery.StartsAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts3.Admin.PriceLists.Request.CreateQuery.StartsAt.Not? = nil,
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

extension MedusaContracts3.Admin.PriceLists.Request.CreateQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct EndsAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts3.Admin.PriceLists.Request.CreateQuery.EndsAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts3.Admin.PriceLists.Request.CreateQuery.EndsAt.Not?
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
            eq: MedusaContracts3.Admin.PriceLists.Request.CreateQuery.EndsAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts3.Admin.PriceLists.Request.CreateQuery.EndsAt.Not? = nil,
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

extension MedusaContracts3.Admin.PriceLists.Request.CreateQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case draft
        case active
    }
}

extension MedusaContracts3.Admin.PriceLists.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "draft": .draft
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .draft: "draft"
        case .other(let value): value
        }
    }
}

extension MedusaContracts3.Admin.PriceLists.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sale": .sale
            case "override": .override
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sale: "sale"
        case .override: "override"
        case .other(let value): value
        }
    }
}

extension MedusaContracts3.Admin.PriceLists.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case draft
        case other(String)
    }
}

extension MedusaContracts3.Admin.PriceLists.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sale
        case override
        case other(String)
    }
}

extension MedusaContracts3.Admin.PriceLists.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "draft": .draft
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .draft: "draft"
        case .other(let value): value
        }
    }
}

extension MedusaContracts3.Admin.PriceLists.Request.Update.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sale": .sale
            case "override": .override
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sale: "sale"
        case .override: "override"
        case .other(let value): value
        }
    }
}

extension MedusaContracts3.Admin.PriceLists.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case draft
        case other(String)
    }
}

extension MedusaContracts3.Admin.PriceLists.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sale
        case override
        case other(String)
    }
}
