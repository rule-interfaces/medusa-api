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

extension MedusaContracts4.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Returns: Returns.Interface, Sendable {
        public protocol Interface {
            var dismissItems: MedusaContracts4.Admin.Returns.DismissItems { get }
            var receive: MedusaContracts4.Admin.Returns.Receive { get }
            var receiveItems: MedusaContracts4.Admin.Returns.ReceiveItems { get }
            var request: MedusaContracts4.Admin.Returns.Request { get }
            var requestItems: MedusaContracts4.Admin.Returns.RequestItems { get }
            var shippingMethod: MedusaContracts4.Admin.Returns.ShippingMethod { get }
            func list(_ query: MedusaContracts4.Admin.Returns.RequestValues.ListQuery) async throws(Medusa.Failure) -> MedusaContracts4.Admin.Returns.Reply.List
            func create(
                _ query: MedusaContracts4.Admin.Returns.RequestValues.CreateQuery,
                _ request: MedusaContracts4.Admin.Returns.RequestValues.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminOrderReturnResponse
            func get(id: String, _ query: MedusaContracts4.Admin.Returns.RequestValues.GetQuery) async throws(Medusa.Failure) -> Medusa.AdminReturnResponse
            func update(
                id: String,
                _ query: MedusaContracts4.Admin.Returns.RequestValues.UpdateQuery,
                _ request: MedusaContracts4.Admin.Returns.RequestValues.Update
            ) async throws(Medusa.Failure) -> Medusa.AdminReturnPreviewResponse
            func cancel(id: String, _ request: MedusaContracts4.Admin.Returns.RequestValues.Cancel) async throws(Medusa.Failure) -> Medusa.AdminReturnResponse
        }
    }
}

extension MedusaContracts4.Admin.Returns: HTTP.Interface {}

extension MedusaContracts4.Admin.Returns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/returns"
        HTTP.Query.form(MedusaContracts4.Admin.Returns.RequestValues.ListQuery.self)
    }
}

extension MedusaContracts4.Admin.Returns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/returns"
        HTTP.Query.form(MedusaContracts4.Admin.Returns.RequestValues.CreateQuery.self)
        HTTP.Body.json(MedusaContracts4.Admin.Returns.RequestValues.Create.self)
    }
}

extension MedusaContracts4.Admin.Returns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/returns"
        \.id
        HTTP.Query.form(MedusaContracts4.Admin.Returns.RequestValues.GetQuery.self)
    }
}

extension MedusaContracts4.Admin.Returns.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/returns"
        \.id
        HTTP.Query.form(MedusaContracts4.Admin.Returns.RequestValues.UpdateQuery.self)
        HTTP.Body.json(MedusaContracts4.Admin.Returns.RequestValues.Update.self)
    }
}

extension MedusaContracts4.Admin.Returns.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/returns"
        \.id
        "cancel"
        HTTP.Body.json(MedusaContracts4.Admin.Returns.RequestValues.Cancel.self)
    }
}

extension MedusaContracts4.Admin.Returns {
    public enum RequestValues {}
}

extension MedusaContracts4.Admin.Returns.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var id: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Id?
        public var status: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Status?
        public var createdAt: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt?
        public var updatedAt: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt?
        public var withDeleted: Bool?
        public var orderId: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.OrderId?

        @inline(never)
        public init(
            fields: String? = nil,
            offset: Double? = nil,
            limit: Double? = nil,
            order: String? = nil,
            id: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Id? = nil,
            status: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Status? = nil,
            createdAt: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt? = nil,
            updatedAt: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt? = nil,
            withDeleted: Bool? = nil,
            orderId: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.OrderId? = nil
        ) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.id = id
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.withDeleted = withDeleted
            self.orderId = orderId
        }
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var orderId: String
        public var locationId: String?
        public var description: String?
        public var internalNote: String?
        public var noNotification: Bool?
        public var metadata: JSON?

        public init(orderId: String, locationId: String? = nil, description: String? = nil, internalNote: String? = nil, noNotification: Bool? = nil, metadata: JSON? = nil) {
            self.orderId = orderId
            self.locationId = locationId
            self.description = description
            self.internalNote = internalNote
            self.noNotification = noNotification
            self.metadata = metadata
        }
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var locationId: String?
        public var noNotification: Bool?
        public var metadata: JSON?

        public init(locationId: String? = nil, noNotification: Bool? = nil, metadata: JSON? = nil) {
            self.locationId = locationId
            self.noNotification = noNotification
            self.metadata = metadata
        }
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var noNotification: Bool?

        public init(noNotification: Bool? = nil) {
            self.noNotification = noNotification
        }
    }
}

extension MedusaContracts4.Admin.Returns {
    public enum Reply {}
}

extension MedusaContracts4.Admin.Returns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var returns: [Medusa.AdminReturn]

        public init(limit: Double, offset: Double, count: Double, returns: [Medusa.AdminReturn]) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.returns = returns
        }
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Id.IdValue.Eq {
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

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Id.IdValue.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .not(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .not(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Id.IdValue {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Id.IdValue {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case not([String: String])
        case list([String])
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Id {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Id.IdValue.fields, node) { return .id(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .id(let value): try MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Id.IdValue.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Id {
    @Form(keys: .snake, arrays: .repeated)
    public struct IdValue: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Id.IdValue.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Id.IdValue.Not?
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
            eq: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Id.IdValue.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Id.IdValue.Not? = nil,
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

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Status.StatusValue.Eq {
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

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Status.StatusValue.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .not(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .not(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Status.StatusValue {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Status.StatusValue {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case not([String: String])
        case list([String])
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Status {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .object(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Status.StatusValue.fields, node) { return .status(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 4 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .status(let value): try MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Status.StatusValue.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Status {
    @Form(keys: .snake, arrays: .repeated)
    public struct StatusValue: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Status.StatusValue.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Status.StatusValue.Not?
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
            eq: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Status.StatusValue.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Status.StatusValue.Not? = nil,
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

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt.Eq {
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

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt.Not.Object.Eq {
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

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt.Not.Object.Not {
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

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt.Not.Object {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt.Not.Object {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt.Not.Object.fields, node) { return .object(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt.Not.Object.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt.Not {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt.Not.Object.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt.Not.Object.Not?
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
            eq: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt.Not.Object.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt.Not.Object.Not? = nil,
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

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object(MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt.Not.Object)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt.Eq {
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

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt.Not.Object.Eq {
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

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt.Not.Object.Not {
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

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt.Not.Object {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt.Not.Object {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt.Not.Object.fields, node) { return .object(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt.Not.Object.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt.Not {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt.Not.Object.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt.Not.Object.Not?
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
            eq: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt.Not.Object.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt.Not.Object.Not? = nil,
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

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object(MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt.Not.Object)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.OrderId.OrderIdValue.Eq {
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

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.OrderId.OrderIdValue.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .not(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .not(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.OrderId.OrderIdValue {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.OrderId.OrderIdValue {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case not([String: String])
        case list([String])
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.OrderId {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(MedusaContracts4.Admin.Returns.RequestValues.ListQuery.OrderId.OrderIdValue.fields, node) { return .orderId(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .orderId(let value): try MedusaContracts4.Admin.Returns.RequestValues.ListQuery.OrderId.OrderIdValue.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery.OrderId {
    @Form(keys: .snake, arrays: .repeated)
    public struct OrderIdValue: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.OrderId.OrderIdValue.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.OrderId.OrderIdValue.Not?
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
            eq: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.OrderId.OrderIdValue.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.OrderId.OrderIdValue.Not? = nil,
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

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
        case id(MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Id.IdValue)
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery {
    public indirect enum Status: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
        case status(MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Status.StatusValue)
    }
}

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt.Not?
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
            eq: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt.Not? = nil,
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

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt.Not?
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
            eq: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt.Not? = nil,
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

extension MedusaContracts4.Admin.Returns.RequestValues.ListQuery {
    public indirect enum OrderId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
        case orderId(MedusaContracts4.Admin.Returns.RequestValues.ListQuery.OrderId.OrderIdValue)
    }
}
