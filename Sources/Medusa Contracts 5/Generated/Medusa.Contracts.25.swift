import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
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

extension MedusaContracts5.Admin.Views {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configurations: Configurations.Interface, Sendable {
        public protocol Interface {
            var active: MedusaContracts5.Admin.Views.Configurations.Active { get }
            func list(entity: String, _ query: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery) async throws(Medusa.Failure) -> MedusaContracts5.Admin.Views.Configurations.Reply.List
            func create(entity: String, _ request: MedusaContracts5.Admin.Views.Configurations.Request.Create) async throws(Medusa.Failure) -> Medusa.AdminViewConfigurationResponse
            func get(entity: String, id: String, _ query: MedusaContracts5.Admin.Views.Configurations.Request.GetQuery) async throws(Medusa.Failure) -> Medusa.AdminViewConfigurationResponse
            func update(entity: String, id: String, _ request: MedusaContracts5.Admin.Views.Configurations.Request.Update) async throws(Medusa.Failure) -> Medusa.AdminViewConfigurationResponse
            func delete(entity: String, id: String) async throws(Medusa.Failure) -> MedusaContracts5.Admin.Views.Configurations.Reply.Delete
        }
    }
}

extension MedusaContracts5.Admin.Views.Configurations: HTTP.Interface {}

extension MedusaContracts5.Admin.Views.Configurations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/views"
        \.entity
        "configurations"
        HTTP.Query.form(MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.self)
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/views"
        \.entity
        "configurations"
        HTTP.Body.json(MedusaContracts5.Admin.Views.Configurations.Request.Create.self)
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("admin/views/{}/configurations/active")
        "admin/views"
        \.entity
        "configurations"
        \.id
        HTTP.Query.form(MedusaContracts5.Admin.Views.Configurations.Request.GetQuery.self)
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("admin/views/{}/configurations/active")
        "admin/views"
        \.entity
        "configurations"
        \.id
        HTTP.Body.json(MedusaContracts5.Admin.Views.Configurations.Request.Update.self)
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/views"
        \.entity
        "configurations"
        \.id
    }
}

extension MedusaContracts5.Admin.Views.Configurations {
    public enum Request {}
}

extension MedusaContracts5.Admin.Views.Configurations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var withDeleted: Bool?
        public var id: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.Id?
        public var entity: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.Entity?
        public var name: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.Name?
        public var userId: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.UserId?
        public var isSystemDefault: Bool?
        public var createdAt: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.CreatedAt?
        public var updatedAt: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.UpdatedAt?
        public var fields: String?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?

        @inline(never)
        public init(
            offset: Double? = nil,
            limit: Double? = nil,
            order: String? = nil,
            withDeleted: Bool? = nil,
            id: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.Id? = nil,
            entity: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.Entity? = nil,
            name: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.Name? = nil,
            userId: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.UserId? = nil,
            isSystemDefault: Bool? = nil,
            createdAt: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.CreatedAt? = nil,
            updatedAt: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.UpdatedAt? = nil,
            fields: String? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil
        ) {
            self.offset = offset
            self.limit = limit
            self.order = order
            self.withDeleted = withDeleted
            self.id = id
            self.entity = entity
            self.name = name
            self.userId = userId
            self.isSystemDefault = isSystemDefault
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.fields = fields
            self.and = and
            self.or = or
        }
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var isSystemDefault: Bool?
        public var setActive: Bool?
        public var configuration: MedusaContracts5.Admin.Views.Configurations.Request.Create.Configuration?
        public var name: String?

        public init(isSystemDefault: Bool? = nil, setActive: Bool? = nil, configuration: MedusaContracts5.Admin.Views.Configurations.Request.Create.Configuration? = nil, name: String? = nil) {
            self.isSystemDefault = isSystemDefault
            self.setActive = setActive
            self.configuration = configuration
            self.name = name
        }
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var setActive: Bool?
        public var name: String?
        public var isSystemDefault: Bool?
        public var configuration: MedusaContracts5.Admin.Views.Configurations.Request.Update.Configuration?

        public init(setActive: Bool? = nil, name: String? = nil, isSystemDefault: Bool? = nil, configuration: MedusaContracts5.Admin.Views.Configurations.Request.Update.Configuration? = nil) {
            self.setActive = setActive
            self.name = name
            self.isSystemDefault = isSystemDefault
            self.configuration = configuration
        }
    }
}

extension MedusaContracts5.Admin.Views.Configurations {
    public enum Reply {}
}

extension MedusaContracts5.Admin.Views.Configurations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var viewConfigurations: [Medusa.AdminViewConfiguration]
        public var estimateCount: Double?

        public init(limit: Double, offset: Double, count: Double, viewConfigurations: [Medusa.AdminViewConfiguration], estimateCount: Double? = nil) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.viewConfigurations = viewConfigurations
            self.estimateCount = estimateCount
        }
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool

        public init(id: String, object: String, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.Id {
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

extension MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.Entity {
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

extension MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.Name {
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

extension MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.UserId {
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

extension MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.CreatedAt.Eq {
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

extension MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.CreatedAt.Not {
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

extension MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.CreatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.CreatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.UpdatedAt.Eq {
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

extension MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.UpdatedAt.Not {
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

extension MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.UpdatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.UpdatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Request.ListQuery {
    public indirect enum Entity: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Request.ListQuery {
    public indirect enum Name: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Request.ListQuery {
    public indirect enum UserId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.CreatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.CreatedAt.Not?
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
            eq: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.CreatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.CreatedAt.Not? = nil,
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

extension MedusaContracts5.Admin.Views.Configurations.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.UpdatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.UpdatedAt.Not?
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
            eq: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.UpdatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.UpdatedAt.Not? = nil,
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

extension MedusaContracts5.Admin.Views.Configurations.Request.Create.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sorting: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var desc: Bool

        public init(id: String, desc: Bool) {
            self.id = id
            self.desc = desc
        }
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        public var visibleColumns: [String]
        public var columnOrder: [String]
        public var search: String?
        public var columnWidths: JSON?
        public var filters: JSON?
        public var sorting: MedusaContracts5.Admin.Views.Configurations.Request.Create.Configuration.Sorting?

        public init(
            visibleColumns: [String],
            columnOrder: [String],
            search: String? = nil,
            columnWidths: JSON? = nil,
            filters: JSON? = nil,
            sorting: MedusaContracts5.Admin.Views.Configurations.Request.Create.Configuration.Sorting? = nil
        ) {
            self.visibleColumns = visibleColumns
            self.columnOrder = columnOrder
            self.search = search
            self.columnWidths = columnWidths
            self.filters = filters
            self.sorting = sorting
        }
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Request.Update.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sorting: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var desc: Bool

        public init(id: String, desc: Bool) {
            self.id = id
            self.desc = desc
        }
    }
}

extension MedusaContracts5.Admin.Views.Configurations.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        public var search: String?
        public var visibleColumns: [String]?
        public var columnOrder: [String]?
        public var columnWidths: JSON?
        public var filters: JSON?
        public var sorting: MedusaContracts5.Admin.Views.Configurations.Request.Update.Configuration.Sorting?

        public init(
            search: String? = nil,
            visibleColumns: [String]? = nil,
            columnOrder: [String]? = nil,
            columnWidths: JSON? = nil,
            filters: JSON? = nil,
            sorting: MedusaContracts5.Admin.Views.Configurations.Request.Update.Configuration.Sorting? = nil
        ) {
            self.search = search
            self.visibleColumns = visibleColumns
            self.columnOrder = columnOrder
            self.columnWidths = columnWidths
            self.filters = filters
            self.sorting = sorting
        }
    }
}
