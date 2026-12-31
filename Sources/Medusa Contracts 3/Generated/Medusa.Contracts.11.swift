public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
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

extension MedusaContracts3.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            var export: MedusaContracts3.Admin.Orders.Export { get }
            var changes: MedusaContracts3.Admin.Orders.Changes { get }
            var fulfillments: MedusaContracts3.Admin.Orders.Fulfillments { get }
            var lineItems: MedusaContracts3.Admin.Orders.LineItems { get }
            var paymentSessions: MedusaContracts3.Admin.Orders.PaymentSessions { get }
            var preview: MedusaContracts3.Admin.Orders.Preview { get }
            var shippingOptions: MedusaContracts3.Admin.Orders.ShippingOptions { get }
            var transfer: MedusaContracts3.Admin.Orders.Transfer { get }
            func list(_ query: MedusaContracts3.Admin.Orders.Request.ListQuery) async throws(Medusa.Failure) -> MedusaContracts3.Admin.Orders.Reply.List
            func get(id: String, _ query: MedusaContracts3.Admin.Orders.Request.GetQuery) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse
            func update(
                id: String,
                _ query: MedusaContracts3.Admin.Orders.Request.UpdateQuery,
                _ request: MedusaContracts3.Admin.Orders.Request.Update
            ) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse
            func archive(id: String, _ query: MedusaContracts3.Admin.Orders.Request.ArchiveQuery) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse
            func cancel(id: String, _ query: MedusaContracts3.Admin.Orders.Request.CancelQuery) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse
            func complete(
                id: String,
                _ query: MedusaContracts3.Admin.Orders.Request.CompleteQuery,
                _ request: MedusaContracts3.Admin.Orders.Request.Complete
            ) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse
            func creditLines(
                id: String,
                _ query: MedusaContracts3.Admin.Orders.Request.CreditLinesQuery,
                _ request: MedusaContracts3.Admin.Orders.Request.CreditLines
            ) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse
        }
    }
}

extension MedusaContracts3.Admin.Orders: HTTP.Interface {}

extension MedusaContracts3.Admin.Orders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/orders"
        HTTP.Query.form(MedusaContracts3.Admin.Orders.Request.ListQuery.self)
    }
}

extension MedusaContracts3.Admin.Orders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/orders"
        \.id
        HTTP.Query.form(MedusaContracts3.Admin.Orders.Request.GetQuery.self)
    }
}

extension MedusaContracts3.Admin.Orders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("admin/orders/export")
        "admin/orders"
        \.id
        HTTP.Query.form(MedusaContracts3.Admin.Orders.Request.UpdateQuery.self)
        HTTP.Body.json(MedusaContracts3.Admin.Orders.Request.Update.self)
    }
}

extension MedusaContracts3.Admin.Orders.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/orders"
        \.id
        "archive"
        HTTP.Query.form(MedusaContracts3.Admin.Orders.Request.ArchiveQuery.self)
    }
}

extension MedusaContracts3.Admin.Orders.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/orders"
        \.id
        "cancel"
        HTTP.Query.form(MedusaContracts3.Admin.Orders.Request.CancelQuery.self)
    }
}

extension MedusaContracts3.Admin.Orders.Complete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/orders"
        \.id
        "complete"
        HTTP.Query.form(MedusaContracts3.Admin.Orders.Request.CompleteQuery.self)
        HTTP.Body.json(MedusaContracts3.Admin.Orders.Request.Complete.self)
    }
}

extension MedusaContracts3.Admin.Orders.CreditLines: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/orders"
        \.id
        "credit-lines"
        HTTP.Query.form(MedusaContracts3.Admin.Orders.Request.CreditLinesQuery.self)
        HTTP.Body.json(MedusaContracts3.Admin.Orders.Request.CreditLines.self)
    }
}

extension MedusaContracts3.Admin.Orders {
    public enum Request {}
}

extension MedusaContracts3.Admin.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var id: MedusaContracts3.Admin.Orders.Request.ListQuery.Id?
        public var status: MedusaContracts3.Admin.Orders.Request.ListQuery.Status?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        public var salesChannelId: [String]?
        public var regionId: MedusaContracts3.Admin.Orders.Request.ListQuery.RegionId?
        public var q: String?
        public var createdAt: MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt?
        public var updatedAt: MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt?
        public var customerId: MedusaContracts3.Admin.Orders.Request.ListQuery.CustomerId?
        public var withDeleted: Bool?

        @inline(never)
        public init(
            fields: String? = nil,
            offset: Double? = nil,
            limit: Double? = nil,
            order: String? = nil,
            id: MedusaContracts3.Admin.Orders.Request.ListQuery.Id? = nil,
            status: MedusaContracts3.Admin.Orders.Request.ListQuery.Status? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            salesChannelId: [String]? = nil,
            regionId: MedusaContracts3.Admin.Orders.Request.ListQuery.RegionId? = nil,
            q: String? = nil,
            createdAt: MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt? = nil,
            updatedAt: MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt? = nil,
            customerId: MedusaContracts3.Admin.Orders.Request.ListQuery.CustomerId? = nil,
            withDeleted: Bool? = nil
        ) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.id = id
            self.status = status
            self.and = and
            self.or = or
            self.salesChannelId = salesChannelId
            self.regionId = regionId
            self.q = q
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.customerId = customerId
            self.withDeleted = withDeleted
        }
    }
}

extension MedusaContracts3.Admin.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var version: Double?

        public init(fields: String? = nil, version: Double? = nil) {
            self.fields = fields
            self.version = version
        }
    }
}

extension MedusaContracts3.Admin.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var version: Double?
        public var fields: String?

        public init(version: Double? = nil, fields: String? = nil) {
            self.version = version
            self.fields = fields
        }
    }
}

extension MedusaContracts3.Admin.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var shippingAddress: Medusa.OrderAddress?
        public var billingAddress: Medusa.OrderAddress?
        public var metadata: JSON?
        public var locale: String?

        public init(
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            shippingAddress: Medusa.OrderAddress? = nil,
            billingAddress: Medusa.OrderAddress? = nil,
            metadata: JSON? = nil,
            locale: String? = nil
        ) {
            self.email = email
            self.shippingAddress = shippingAddress
            self.billingAddress = billingAddress
            self.metadata = metadata
            self.locale = locale
        }
    }
}

extension MedusaContracts3.Admin.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ArchiveQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var version: Double?

        public init(fields: String? = nil, version: Double? = nil) {
            self.fields = fields
            self.version = version
        }
    }
}

extension MedusaContracts3.Admin.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CancelQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var version: Double?

        public init(fields: String? = nil, version: Double? = nil) {
            self.fields = fields
            self.version = version
        }
    }
}

extension MedusaContracts3.Admin.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CompleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var version: Double?

        public init(fields: String? = nil, version: Double? = nil) {
            self.fields = fields
            self.version = version
        }
    }
}

extension MedusaContracts3.Admin.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Complete: Hashable, Sendable, JSON.Coded {
        public var additionalData: JSON?

        public init(additionalData: JSON? = nil) {
            self.additionalData = additionalData
        }
    }
}

extension MedusaContracts3.Admin.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreditLinesQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var version: Double?

        public init(fields: String? = nil, version: Double? = nil) {
            self.fields = fields
            self.version = version
        }
    }
}

extension MedusaContracts3.Admin.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditLines: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public var reference: String
        public var referenceId: String
        public var metadata: JSON?

        public init(amount: Double, reference: String, referenceId: String, metadata: JSON? = nil) {
            self.amount = amount
            self.reference = reference
            self.referenceId = referenceId
            self.metadata = metadata
        }
    }
}

extension MedusaContracts3.Admin.Orders {
    public enum Reply {}
}

extension MedusaContracts3.Admin.Orders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var orders: [Medusa.AdminOrder]

        public init(limit: Double, offset: Double, count: Double, orders: [Medusa.AdminOrder]) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.orders = orders
        }
    }
}

extension MedusaContracts3.Admin.Orders.Request.ListQuery.Id {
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

extension MedusaContracts3.Admin.Orders.Request.ListQuery.Status.Choice {
    public var description: String { rawValue }
}

extension MedusaContracts3.Admin.Orders.Request.ListQuery.Status.List {
    public var description: String { rawValue }
}

extension MedusaContracts3.Admin.Orders.Request.ListQuery.Status.StatusValue.Eq {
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

extension MedusaContracts3.Admin.Orders.Request.ListQuery.Status.StatusValue.Not {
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

extension MedusaContracts3.Admin.Orders.Request.ListQuery.Status.StatusValue {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Orders.Request.ListQuery.Status.StatusValue {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case not([String: String])
        case list([String])
    }
}

extension MedusaContracts3.Admin.Orders.Request.ListQuery.Status {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(MedusaContracts3.Admin.Orders.Request.ListQuery.Status.Choice.fields, node) { return .choice(value) }
                if let value = Medusa.read(Form.Repeated(MedusaContracts3.Admin.Orders.Request.ListQuery.Status.List.fields), node) { return .list(value) }
                if let value = Medusa.read(MedusaContracts3.Admin.Orders.Request.ListQuery.Status.StatusValue.fields, node) { return .status(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try MedusaContracts3.Admin.Orders.Request.ListQuery.Status.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(MedusaContracts3.Admin.Orders.Request.ListQuery.Status.List.fields).serialize(value, into: &node)
                case .status(let value): try MedusaContracts3.Admin.Orders.Request.ListQuery.Status.StatusValue.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Orders.Request.ListQuery.Status {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case canceled
        case completed
        case pending
        case draft
        case archived
        case requiresAction = "requires_action"
    }
}

extension MedusaContracts3.Admin.Orders.Request.ListQuery.Status {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case canceled
        case completed
        case pending
        case draft
        case archived
        case requiresAction = "requires_action"
    }
}

extension MedusaContracts3.Admin.Orders.Request.ListQuery.Status {
    @Form(keys: .snake, arrays: .repeated)
    public struct StatusValue: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts3.Admin.Orders.Request.ListQuery.Status.StatusValue.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts3.Admin.Orders.Request.ListQuery.Status.StatusValue.Not?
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
            eq: MedusaContracts3.Admin.Orders.Request.ListQuery.Status.StatusValue.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts3.Admin.Orders.Request.ListQuery.Status.StatusValue.Not? = nil,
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

extension MedusaContracts3.Admin.Orders.Request.ListQuery.RegionId {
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

extension MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt.Eq {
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

extension MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt.Not.Object.Eq {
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

extension MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt.Not.Object.Not {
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

extension MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt.Not.Object {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt.Not.Object {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt.Not.Object.fields, node) { return .object(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt.Not.Object.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt.Not {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt.Not.Object.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt.Not.Object.Not?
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
            eq: MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt.Not.Object.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt.Not.Object.Not? = nil,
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

extension MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object(MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt.Not.Object)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt.Eq {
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

extension MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt.Not.Object.Eq {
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

extension MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt.Not.Object.Not {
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

extension MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt.Not.Object {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt.Not.Object {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt.Not.Object.fields, node) { return .object(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt.Not.Object.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt.Not {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt.Not.Object.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt.Not.Object.Not?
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
            eq: MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt.Not.Object.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt.Not.Object.Not? = nil,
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

extension MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object(MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt.Not.Object)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Orders.Request.ListQuery.CustomerId {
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

extension MedusaContracts3.Admin.Orders.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Orders.Request.ListQuery {
    public indirect enum Status: Hashable, Sendable, Form.Coded {
        case choice(MedusaContracts3.Admin.Orders.Request.ListQuery.Status.Choice)
        case list([MedusaContracts3.Admin.Orders.Request.ListQuery.Status.List])
        case status(MedusaContracts3.Admin.Orders.Request.ListQuery.Status.StatusValue)
    }
}

extension MedusaContracts3.Admin.Orders.Request.ListQuery {
    public indirect enum RegionId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Orders.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt.Not?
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
            eq: MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt.Not? = nil,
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

extension MedusaContracts3.Admin.Orders.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt.Not?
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
            eq: MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt.Not? = nil,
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

extension MedusaContracts3.Admin.Orders.Request.ListQuery {
    public indirect enum CustomerId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
