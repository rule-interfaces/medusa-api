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
    public struct TaxRegions: TaxRegions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MedusaContracts5.Admin.TaxRegions.Request.ListQuery) async throws(Medusa.Failure) -> MedusaContracts5.Admin.TaxRegions.Reply.List
            func create(
                _ query: MedusaContracts5.Admin.TaxRegions.Request.CreateQuery,
                _ request: MedusaContracts5.Admin.TaxRegions.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminTaxRegionResponse
            func get(id: String, _ query: MedusaContracts5.Admin.TaxRegions.Request.GetQuery) async throws(Medusa.Failure) -> Medusa.AdminTaxRegionResponse
            func update(
                id: String,
                _ query: MedusaContracts5.Admin.TaxRegions.Request.UpdateQuery,
                _ request: MedusaContracts5.Admin.TaxRegions.Request.Update
            ) async throws(Medusa.Failure) -> Medusa.AdminTaxRegionResponse
            func delete(id: String) async throws(Medusa.Failure) -> Medusa.AdminTaxRegionDeleteResponse
        }
    }
}

extension MedusaContracts5.Admin.TaxRegions: HTTP.Interface {}

extension MedusaContracts5.Admin.TaxRegions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/tax-regions"
        HTTP.Query.form(MedusaContracts5.Admin.TaxRegions.Request.ListQuery.self)
    }
}

extension MedusaContracts5.Admin.TaxRegions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/tax-regions"
        HTTP.Query.form(MedusaContracts5.Admin.TaxRegions.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts5.Admin.TaxRegions.Request.Create.self)
    }
}

extension MedusaContracts5.Admin.TaxRegions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/tax-regions"
        \.id
        HTTP.Query.form(MedusaContracts5.Admin.TaxRegions.Request.GetQuery.self)
    }
}

extension MedusaContracts5.Admin.TaxRegions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/tax-regions"
        \.id
        HTTP.Query.form(MedusaContracts5.Admin.TaxRegions.Request.UpdateQuery.self)
        HTTP.Body.json(MedusaContracts5.Admin.TaxRegions.Request.Update.self)
    }
}

extension MedusaContracts5.Admin.TaxRegions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/tax-regions"
        \.id
    }
}

extension MedusaContracts5.Admin.TaxRegions {
    public enum Request {}
}

extension MedusaContracts5.Admin.TaxRegions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var q: String?
        public var id: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.Id?
        public var countryCode: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CountryCode?
        public var provinceCode: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.ProvinceCode?
        public var parentId: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.ParentId?
        public var createdBy: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedBy?
        public var createdAt: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt?
        public var updatedAt: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt?
        public var deletedAt: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt?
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
            id: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.Id? = nil,
            countryCode: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CountryCode? = nil,
            provinceCode: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.ProvinceCode? = nil,
            parentId: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.ParentId? = nil,
            createdBy: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedBy? = nil,
            createdAt: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt? = nil,
            updatedAt: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt? = nil,
            deletedAt: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt? = nil,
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
            self.countryCode = countryCode
            self.provinceCode = provinceCode
            self.parentId = parentId
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.and = and
            self.or = or
            self.withDeleted = withDeleted
        }
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var countryCode: String
        public var provinceCode: String?
        public var parentId: String?
        public var defaultTaxRate: MedusaContracts5.Admin.TaxRegions.Request.Create.DefaultTaxRate?
        public var metadata: JSON?
        public var providerId: String?

        public init(
            countryCode: String,
            provinceCode: String? = nil,
            parentId: String? = nil,
            defaultTaxRate: MedusaContracts5.Admin.TaxRegions.Request.Create.DefaultTaxRate? = nil,
            metadata: JSON? = nil,
            providerId: String? = nil
        ) {
            self.countryCode = countryCode
            self.provinceCode = provinceCode
            self.parentId = parentId
            self.defaultTaxRate = defaultTaxRate
            self.metadata = metadata
            self.providerId = providerId
        }
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var provinceCode: String?
        public var metadata: JSON?
        public var providerId: String?

        public init(provinceCode: String? = nil, metadata: JSON? = nil, providerId: String? = nil) {
            self.provinceCode = provinceCode
            self.metadata = metadata
            self.providerId = providerId
        }
    }
}

extension MedusaContracts5.Admin.TaxRegions {
    public enum Reply {}
}

extension MedusaContracts5.Admin.TaxRegions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var taxRegions: [JSON]

        public init(limit: Double, offset: Double, count: Double, taxRegions: [JSON]) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.taxRegions = taxRegions
        }
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.Id {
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

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CountryCode {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CountryCode.Object.fields, node) { return .object(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .object(let value): try MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CountryCode.Object.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CountryCode {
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

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.ProvinceCode {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(MedusaContracts5.Admin.TaxRegions.Request.ListQuery.ProvinceCode.Object.fields, node) { return .object(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .object(let value): try MedusaContracts5.Admin.TaxRegions.Request.ListQuery.ProvinceCode.Object.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.ProvinceCode {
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

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.ParentId {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(MedusaContracts5.Admin.TaxRegions.Request.ListQuery.ParentId.Object.fields, node) { return .object(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .object(let value): try MedusaContracts5.Admin.TaxRegions.Request.ListQuery.ParentId.Object.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.ParentId {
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

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedBy {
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

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object.Eq {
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

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object.Not.Object.Eq {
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

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object.Not.Object.Not {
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

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object.Not.Object {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object.Not.Object {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object.Not.Object.fields, node) { return .object(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object.Not.Object.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object.Not {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object.Not.Object.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object.Not.Object.Not?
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
            eq: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object.Not.Object.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object.Not.Object.Not? = nil,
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

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object(MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object.Not.Object)
        case list([String])
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object.fields, node) { return .object(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object.Not?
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
            eq: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object.Not? = nil,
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

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object.Eq {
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

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object.Not.Object.Eq {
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

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object.Not.Object.Not {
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

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object.Not.Object {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object.Not.Object {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object.Not.Object.fields, node) { return .object(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object.Not.Object.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object.Not {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object.Not.Object.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object.Not.Object.Not?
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
            eq: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object.Not.Object.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object.Not.Object.Not? = nil,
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

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object(MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object.Not.Object)
        case list([String])
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object.fields, node) { return .object(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object.Not?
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
            eq: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object.Not? = nil,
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

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object.Eq {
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

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object.Not.Object.Eq {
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

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object.Not.Object.Not {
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

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object.Not.Object {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object.Not.Object {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object.Not.Object.fields, node) { return .object(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object.Not.Object.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object.Not {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object.Not.Object.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object.Not.Object.Not?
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
            eq: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object.Not.Object.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object.Not.Object.Not? = nil,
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

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object(MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object.Not.Object)
        case list([String])
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object.fields, node) { return .object(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object.Not?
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
            eq: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object.Not? = nil,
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

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery {
    public indirect enum CountryCode: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
        case object(MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CountryCode.Object)
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery {
    public indirect enum ProvinceCode: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
        case object(MedusaContracts5.Admin.TaxRegions.Request.ListQuery.ProvinceCode.Object)
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery {
    public indirect enum ParentId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
        case object(MedusaContracts5.Admin.TaxRegions.Request.ListQuery.ParentId.Object)
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery {
    public indirect enum CreatedBy: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery {
    public indirect enum CreatedAt: Hashable, Sendable, Form.Coded {
        case text(String)
        case object(MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object)
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery {
    public indirect enum UpdatedAt: Hashable, Sendable, Form.Coded {
        case text(String)
        case object(MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object)
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.ListQuery {
    public indirect enum DeletedAt: Hashable, Sendable, Form.Coded {
        case text(String)
        case object(MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object)
    }
}

extension MedusaContracts5.Admin.TaxRegions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultTaxRate: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var name: String
        public var rate: Double?
        public var isCombinable: Bool?
        public var metadata: JSON?

        public init(code: String, name: String, rate: Double? = nil, isCombinable: Bool? = nil, metadata: JSON? = nil) {
            self.code = code
            self.name = name
            self.rate = rate
            self.isCombinable = isCombinable
            self.metadata = metadata
        }
    }
}
