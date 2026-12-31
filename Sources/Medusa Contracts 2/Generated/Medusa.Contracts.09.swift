public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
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

extension MedusaContracts2.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DraftOrders: DraftOrders.Interface, Sendable {
        public protocol Interface {
            var edit: MedusaContracts2.Admin.DraftOrders.Edit { get }
            func list(_ query: MedusaContracts2.Admin.DraftOrders.Request.ListQuery) async throws(Medusa.Failure) -> Medusa.AdminDraftOrderListResponse
            func create(
                _ query: MedusaContracts2.Admin.DraftOrders.Request.CreateQuery,
                _ request: MedusaContracts2.Admin.DraftOrders.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminDraftOrderResponse
            func get(id: String, _ query: MedusaContracts2.Admin.DraftOrders.Request.GetQuery) async throws(Medusa.Failure) -> Medusa.AdminDraftOrderResponse
            func update(
                id: String,
                _ query: MedusaContracts2.Admin.DraftOrders.Request.UpdateQuery,
                _ request: MedusaContracts2.Admin.DraftOrders.Request.Update
            ) async throws(Medusa.Failure) -> Medusa.AdminDraftOrderResponse
            func delete(id: String) async throws(Medusa.Failure)
            func convertToOrder(id: String, _ request: MedusaContracts2.Admin.DraftOrders.Request.ConvertToOrder) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse
        }
    }
}

extension MedusaContracts2.Admin.DraftOrders: HTTP.Interface {}

extension MedusaContracts2.Admin.DraftOrders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/draft-orders"
        HTTP.Query.form(MedusaContracts2.Admin.DraftOrders.Request.ListQuery.self)
    }
}

extension MedusaContracts2.Admin.DraftOrders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/draft-orders"
        HTTP.Query.form(MedusaContracts2.Admin.DraftOrders.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts2.Admin.DraftOrders.Request.Create.self)
    }
}

extension MedusaContracts2.Admin.DraftOrders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/draft-orders"
        \.id
        HTTP.Query.form(MedusaContracts2.Admin.DraftOrders.Request.GetQuery.self)
    }
}

extension MedusaContracts2.Admin.DraftOrders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/draft-orders"
        \.id
        HTTP.Query.form(MedusaContracts2.Admin.DraftOrders.Request.UpdateQuery.self)
        HTTP.Body.json(MedusaContracts2.Admin.DraftOrders.Request.Update.self)
    }
}

extension MedusaContracts2.Admin.DraftOrders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/draft-orders"
        \.id
    }
}

extension MedusaContracts2.Admin.DraftOrders.ConvertToOrder: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/draft-orders"
        \.id
        "convert-to-order"
        HTTP.Body.json(MedusaContracts2.Admin.DraftOrders.Request.ConvertToOrder.self)
    }
}

extension MedusaContracts2.Admin.DraftOrders {
    public enum Request {}
}

extension MedusaContracts2.Admin.DraftOrders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var id: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.Id?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        public var salesChannelId: [String]?
        public var regionId: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.RegionId?
        public var q: String?
        public var createdAt: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt?
        public var updatedAt: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt?
        public var customerId: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CustomerId?
        public var withDeleted: Bool?

        @inline(never)
        public init(
            fields: String? = nil,
            offset: Double? = nil,
            limit: Double? = nil,
            order: String? = nil,
            id: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.Id? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            salesChannelId: [String]? = nil,
            regionId: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.RegionId? = nil,
            q: String? = nil,
            createdAt: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt? = nil,
            updatedAt: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt? = nil,
            customerId: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CustomerId? = nil,
            withDeleted: Bool? = nil
        ) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.id = id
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

extension MedusaContracts2.Admin.DraftOrders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var salesChannelId: String
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var customerId: String
        public var regionId: String
        public var currencyCode: String
        public var shippingMethods: [MedusaContracts2.Admin.DraftOrders.Request.Create.ShippingMethods]
        public var metadata: JSON
        public var status: String?
        public var billingAddress: MedusaContracts2.Admin.DraftOrders.Request.Create.BillingAddress?
        public var shippingAddress: MedusaContracts2.Admin.DraftOrders.Request.Create.ShippingAddress?
        public var items: [MedusaContracts2.Admin.DraftOrders.Request.Create.Items]?
        public var promoCodes: [String]?
        public var noNotificationOrder: Bool?
        public var additionalData: JSON?

        public init(
            salesChannelId: String,
            email: Coder::Coder.Text<Email::Email.Address>,
            customerId: String,
            regionId: String,
            currencyCode: String,
            shippingMethods: [MedusaContracts2.Admin.DraftOrders.Request.Create.ShippingMethods],
            metadata: JSON,
            status: String? = nil,
            billingAddress: MedusaContracts2.Admin.DraftOrders.Request.Create.BillingAddress? = nil,
            shippingAddress: MedusaContracts2.Admin.DraftOrders.Request.Create.ShippingAddress? = nil,
            items: [MedusaContracts2.Admin.DraftOrders.Request.Create.Items]? = nil,
            promoCodes: [String]? = nil,
            noNotificationOrder: Bool? = nil,
            additionalData: JSON? = nil
        ) {
            self.salesChannelId = salesChannelId
            self.email = email
            self.customerId = customerId
            self.regionId = regionId
            self.currencyCode = currencyCode
            self.shippingMethods = shippingMethods
            self.metadata = metadata
            self.status = status
            self.billingAddress = billingAddress
            self.shippingAddress = shippingAddress
            self.items = items
            self.promoCodes = promoCodes
            self.noNotificationOrder = noNotificationOrder
            self.additionalData = additionalData
        }
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var shippingAddress: Medusa.OrderAddress?
        public var billingAddress: Medusa.OrderAddress?
        public var metadata: JSON?
        public var customerId: String?
        public var salesChannelId: String?
        public var locale: String?

        @inline(never)
        public init(
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            shippingAddress: Medusa.OrderAddress? = nil,
            billingAddress: Medusa.OrderAddress? = nil,
            metadata: JSON? = nil,
            customerId: String? = nil,
            salesChannelId: String? = nil,
            locale: String? = nil
        ) {
            self.email = email
            self.shippingAddress = shippingAddress
            self.billingAddress = billingAddress
            self.metadata = metadata
            self.customerId = customerId
            self.salesChannelId = salesChannelId
            self.locale = locale
        }
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConvertToOrder: Hashable, Sendable, JSON.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery.Id {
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

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery.RegionId {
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

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt.Eq {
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

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt.Not.Object.Eq {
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

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt.Not.Object.Not {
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

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt.Not.Object {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt.Not.Object {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt.Not.Object.fields, node) { return .object(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt.Not.Object.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt.Not {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt.Not.Object.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt.Not.Object.Not?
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
            eq: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt.Not.Object.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt.Not.Object.Not? = nil,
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

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object(MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt.Not.Object)
        case list([String])
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt.Eq {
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

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt.Not.Object.Eq {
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

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt.Not.Object.Not {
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

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt.Not.Object {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt.Not.Object {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt.Not.Object.fields, node) { return .object(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt.Not.Object.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt.Not {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt.Not.Object.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt.Not.Object.Not?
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
            eq: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt.Not.Object.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt.Not.Object.Not? = nil,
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

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object(MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt.Not.Object)
        case list([String])
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CustomerId {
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

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery {
    public indirect enum RegionId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt.Not?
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
            eq: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt.Not? = nil,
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

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt.Not?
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
            eq: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt.Not? = nil,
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

extension MedusaContracts2.Admin.DraftOrders.Request.ListQuery {
    public indirect enum CustomerId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request.Create.BillingAddress {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["id", "created_at", "updated_at"]) { return .orderAddress(try Medusa.OrderAddress.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .orderAddress(let value): try Medusa.OrderAddress.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request.Create.ShippingAddress {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["id", "created_at", "updated_at"]) { return .orderAddress(try Medusa.OrderAddress.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .orderAddress(let value): try Medusa.OrderAddress.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request.Create.Items.UnitPrice {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["value", "precision"]) { return .object(try MedusaContracts2.Admin.DraftOrders.Request.Create.Items.UnitPrice.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .object(let value): try MedusaContracts2.Admin.DraftOrders.Request.Create.Items.UnitPrice.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request.Create.Items.UnitPrice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var precision: Double

        public init(value: String, precision: Double) {
            self.value = value
            self.precision = precision
        }
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request.Create.Items {
    public enum UnitPrice: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case object(MedusaContracts2.Admin.DraftOrders.Request.Create.Items.UnitPrice.Object)
        case other(JSON)
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request.Create.ShippingMethods.Amount {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["value", "precision"]) {
                    return .object(try MedusaContracts2.Admin.DraftOrders.Request.Create.ShippingMethods.Amount.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .object(let value): try MedusaContracts2.Admin.DraftOrders.Request.Create.ShippingMethods.Amount.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request.Create.ShippingMethods.Amount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var precision: Double

        public init(value: String, precision: Double) {
            self.value = value
            self.precision = precision
        }
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request.Create.ShippingMethods {
    public enum Amount: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case object(MedusaContracts2.Admin.DraftOrders.Request.Create.ShippingMethods.Amount.Object)
        case other(JSON)
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request.Create {
    public enum BillingAddress: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case orderAddress(Medusa.OrderAddress)
        case other(JSON)
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request.Create {
    public enum ShippingAddress: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case orderAddress(Medusa.OrderAddress)
        case other(JSON)
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var sku: String
        public var barcode: String
        public var variantId: String
        public var unitPrice: MedusaContracts2.Admin.DraftOrders.Request.Create.Items.UnitPrice
        public var quantity: Double
        public var metadata: JSON

        public init(title: String, sku: String, barcode: String, variantId: String, unitPrice: MedusaContracts2.Admin.DraftOrders.Request.Create.Items.UnitPrice, quantity: Double, metadata: JSON) {
            self.title = title
            self.sku = sku
            self.barcode = barcode
            self.variantId = variantId
            self.unitPrice = unitPrice
            self.quantity = quantity
            self.metadata = metadata
        }
    }
}

extension MedusaContracts2.Admin.DraftOrders.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingMethods: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var optionId: String
        public var amount: MedusaContracts2.Admin.DraftOrders.Request.Create.ShippingMethods.Amount
        public var shippingMethodId: String?
        public var data: JSON?

        public init(name: String, optionId: String, amount: MedusaContracts2.Admin.DraftOrders.Request.Create.ShippingMethods.Amount, shippingMethodId: String? = nil, data: JSON? = nil) {
            self.name = name
            self.optionId = optionId
            self.amount = amount
            self.shippingMethodId = shippingMethodId
            self.data = data
        }
    }
}
