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
    public struct TaxRates: TaxRates.Interface, Sendable {
        public protocol Interface {
            var rules: MedusaContracts5.Admin.TaxRates.Rules { get }
            func list(_ query: MedusaContracts5.Admin.TaxRates.Request.ListQuery) async throws(Medusa.Failure) -> MedusaContracts5.Admin.TaxRates.Reply.List
            func create(
                _ query: MedusaContracts5.Admin.TaxRates.Request.CreateQuery,
                _ request: MedusaContracts5.Admin.TaxRates.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminTaxRateResponse
            func get(id: String, _ query: MedusaContracts5.Admin.TaxRates.Request.GetQuery) async throws(Medusa.Failure) -> Medusa.AdminTaxRateResponse
            func update(
                id: String,
                _ query: MedusaContracts5.Admin.TaxRates.Request.UpdateQuery,
                _ request: MedusaContracts5.Admin.TaxRates.Request.Update
            ) async throws(Medusa.Failure) -> Medusa.AdminTaxRateResponse
            func delete(id: String) async throws(Medusa.Failure) -> Medusa.AdminTaxRateDeleteResponse
        }
    }
}

extension MedusaContracts5.Admin.TaxRates: HTTP.Interface {}

extension MedusaContracts5.Admin.TaxRates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/tax-rates"
        HTTP.Query.form(MedusaContracts5.Admin.TaxRates.Request.ListQuery.self)
    }
}

extension MedusaContracts5.Admin.TaxRates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/tax-rates"
        HTTP.Query.form(MedusaContracts5.Admin.TaxRates.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts5.Admin.TaxRates.Request.Create.self)
    }
}

extension MedusaContracts5.Admin.TaxRates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/tax-rates"
        \.id
        HTTP.Query.form(MedusaContracts5.Admin.TaxRates.Request.GetQuery.self)
    }
}

extension MedusaContracts5.Admin.TaxRates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/tax-rates"
        \.id
        HTTP.Query.form(MedusaContracts5.Admin.TaxRates.Request.UpdateQuery.self)
        HTTP.Body.json(MedusaContracts5.Admin.TaxRates.Request.Update.self)
    }
}

extension MedusaContracts5.Admin.TaxRates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/tax-rates"
        \.id
    }
}

extension MedusaContracts5.Admin.TaxRates {
    public enum Request {}
}

extension MedusaContracts5.Admin.TaxRates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var q: String?
        public var taxRegionId: MedusaContracts5.Admin.TaxRates.Request.ListQuery.TaxRegionId?
        public var isDefault: MedusaContracts5.Admin.TaxRates.Request.ListQuery.IsDefault?
        public var createdAt: MedusaContracts5.Admin.TaxRates.Request.ListQuery.CreatedAt?
        public var updatedAt: MedusaContracts5.Admin.TaxRates.Request.ListQuery.UpdatedAt?
        public var deletedAt: MedusaContracts5.Admin.TaxRates.Request.ListQuery.DeletedAt?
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
            taxRegionId: MedusaContracts5.Admin.TaxRates.Request.ListQuery.TaxRegionId? = nil,
            isDefault: MedusaContracts5.Admin.TaxRates.Request.ListQuery.IsDefault? = nil,
            createdAt: MedusaContracts5.Admin.TaxRates.Request.ListQuery.CreatedAt? = nil,
            updatedAt: MedusaContracts5.Admin.TaxRates.Request.ListQuery.UpdatedAt? = nil,
            deletedAt: MedusaContracts5.Admin.TaxRates.Request.ListQuery.DeletedAt? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            withDeleted: Bool? = nil
        ) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.q = q
            self.taxRegionId = taxRegionId
            self.isDefault = isDefault
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.and = and
            self.or = or
            self.withDeleted = withDeleted
        }
    }
}

extension MedusaContracts5.Admin.TaxRates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts5.Admin.TaxRates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var taxRegionId: String
        public var code: String
        public var rate: Double?
        public var rules: [Medusa.AdminCreateTaxRateRule]?
        public var isDefault: Bool?
        public var isCombinable: Bool?
        public var metadata: JSON?

        public init(
            name: String,
            taxRegionId: String,
            code: String,
            rate: Double? = nil,
            rules: [Medusa.AdminCreateTaxRateRule]? = nil,
            isDefault: Bool? = nil,
            isCombinable: Bool? = nil,
            metadata: JSON? = nil
        ) {
            self.name = name
            self.taxRegionId = taxRegionId
            self.code = code
            self.rate = rate
            self.rules = rules
            self.isDefault = isDefault
            self.isCombinable = isCombinable
            self.metadata = metadata
        }
    }
}

extension MedusaContracts5.Admin.TaxRates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts5.Admin.TaxRates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts5.Admin.TaxRates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var rate: Double?
        public var code: String?
        public var rules: [Medusa.AdminCreateTaxRateRule]?
        public var name: String?
        public var isDefault: Bool?
        public var isCombinable: Bool?
        public var metadata: JSON?

        public init(
            rate: Double? = nil,
            code: String? = nil,
            rules: [Medusa.AdminCreateTaxRateRule]? = nil,
            name: String? = nil,
            isDefault: Bool? = nil,
            isCombinable: Bool? = nil,
            metadata: JSON? = nil
        ) {
            self.rate = rate
            self.code = code
            self.rules = rules
            self.name = name
            self.isDefault = isDefault
            self.isCombinable = isCombinable
            self.metadata = metadata
        }
    }
}

extension MedusaContracts5.Admin.TaxRates {
    public enum Reply {}
}

extension MedusaContracts5.Admin.TaxRates.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var taxRates: [Medusa.AdminTaxRate]

        public init(limit: Double, offset: Double, count: Double, taxRates: [Medusa.AdminTaxRate]) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.taxRates = taxRates
        }
    }
}

extension MedusaContracts5.Admin.TaxRates.Request.ListQuery.TaxRegionId {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(MedusaContracts5.Admin.TaxRates.Request.ListQuery.TaxRegionId.Object.fields, node) { return .object(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .object(let value): try MedusaContracts5.Admin.TaxRates.Request.ListQuery.TaxRegionId.Object.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts5.Admin.TaxRates.Request.ListQuery.TaxRegionId {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object: Hashable, Sendable, Form.Coded {
        @Named("$eq")
        public var eq: String?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$like")
        public var like: String?
        @Named("$ilike")
        public var ilike: String?
        @Named("$re")
        public var re: String?
        @Named("$contains")
        public var contains: [String]?
        @Named("$gt")
        public var gt: String?
        @Named("$gte")
        public var gte: String?
        @Named("$lt")
        public var lt: String?
        @Named("$lte")
        public var lte: String?

        public init(
            eq: String? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            like: String? = nil,
            ilike: String? = nil,
            re: String? = nil,
            contains: [String]? = nil,
            gt: String? = nil,
            gte: String? = nil,
            lt: String? = nil,
            lte: String? = nil
        ) {
            self.eq = eq
            self.ne = ne
            self.`in` = `in`
            self.nin = nin
            self.like = like
            self.ilike = ilike
            self.re = re
            self.contains = contains
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
        }
    }
}

extension MedusaContracts5.Admin.TaxRates.Request.ListQuery.IsDefault {
    public var description: String { rawValue }
}

extension MedusaContracts5.Admin.TaxRates.Request.ListQuery.CreatedAt.Eq {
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

extension MedusaContracts5.Admin.TaxRates.Request.ListQuery.CreatedAt.Not {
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

extension MedusaContracts5.Admin.TaxRates.Request.ListQuery.CreatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.TaxRates.Request.ListQuery.CreatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts5.Admin.TaxRates.Request.ListQuery.UpdatedAt.Eq {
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

extension MedusaContracts5.Admin.TaxRates.Request.ListQuery.UpdatedAt.Not {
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

extension MedusaContracts5.Admin.TaxRates.Request.ListQuery.UpdatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.TaxRates.Request.ListQuery.UpdatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts5.Admin.TaxRates.Request.ListQuery.DeletedAt.Eq {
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

extension MedusaContracts5.Admin.TaxRates.Request.ListQuery.DeletedAt.Not {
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

extension MedusaContracts5.Admin.TaxRates.Request.ListQuery.DeletedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.TaxRates.Request.ListQuery.DeletedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts5.Admin.TaxRates.Request.ListQuery {
    public indirect enum TaxRegionId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
        case object(MedusaContracts5.Admin.TaxRates.Request.ListQuery.TaxRegionId.Object)
    }
}

extension MedusaContracts5.Admin.TaxRates.Request.ListQuery {
    public enum IsDefault: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension MedusaContracts5.Admin.TaxRates.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts5.Admin.TaxRates.Request.ListQuery.CreatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts5.Admin.TaxRates.Request.ListQuery.CreatedAt.Not?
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
            eq: MedusaContracts5.Admin.TaxRates.Request.ListQuery.CreatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts5.Admin.TaxRates.Request.ListQuery.CreatedAt.Not? = nil,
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

extension MedusaContracts5.Admin.TaxRates.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts5.Admin.TaxRates.Request.ListQuery.UpdatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts5.Admin.TaxRates.Request.ListQuery.UpdatedAt.Not?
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
            eq: MedusaContracts5.Admin.TaxRates.Request.ListQuery.UpdatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts5.Admin.TaxRates.Request.ListQuery.UpdatedAt.Not? = nil,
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

extension MedusaContracts5.Admin.TaxRates.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeletedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts5.Admin.TaxRates.Request.ListQuery.DeletedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts5.Admin.TaxRates.Request.ListQuery.DeletedAt.Not?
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
            eq: MedusaContracts5.Admin.TaxRates.Request.ListQuery.DeletedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts5.Admin.TaxRates.Request.ListQuery.DeletedAt.Not? = nil,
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
