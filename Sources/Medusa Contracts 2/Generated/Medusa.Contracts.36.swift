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
public import Medusa_Types_2

extension MedusaContracts2.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GiftCards: GiftCards.Interface, Sendable {
        public protocol Interface {
            var orders: MedusaContracts2.Admin.GiftCards.Orders { get }
            func list(_ query: MedusaContracts2.Admin.GiftCards.Request.ListQuery) async throws(Medusa.Failure) -> Medusa.AdminGiftCardsResponse
            func create(_ request: MedusaContracts2.Admin.GiftCards.Request.Create) async throws(Medusa.Failure) -> Medusa.AdminGiftCardResponse
            func get(id: String) async throws(Medusa.Failure) -> Medusa.AdminGiftCardResponse
            func update(id: String, _ request: MedusaContracts2.Admin.GiftCards.Request.Update) async throws(Medusa.Failure) -> Medusa.AdminGiftCardResponse
        }
    }
}

extension MedusaContracts2.Admin.GiftCards: HTTP.Interface {}

extension MedusaContracts2.Admin.GiftCards.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/gift-cards"
        HTTP.Query.form(MedusaContracts2.Admin.GiftCards.Request.ListQuery.self)
    }
}

extension MedusaContracts2.Admin.GiftCards.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/gift-cards"
        HTTP.Body.json(MedusaContracts2.Admin.GiftCards.Request.Create.self)
    }
}

extension MedusaContracts2.Admin.GiftCards.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/gift-cards"
        \.id
    }
}

extension MedusaContracts2.Admin.GiftCards.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/gift-cards"
        \.id
        HTTP.Body.json(MedusaContracts2.Admin.GiftCards.Request.Update.self)
    }
}

extension MedusaContracts2.Admin.GiftCards {
    public enum Request {}
}

extension MedusaContracts2.Admin.GiftCards.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var id: MedusaContracts2.Admin.GiftCards.Request.ListQuery.Id?
        public var customerId: MedusaContracts2.Admin.GiftCards.Request.ListQuery.CustomerId?
        public var createdAt: MedusaContracts2.Admin.GiftCards.Request.ListQuery.CreatedAt?
        public var updatedAt: MedusaContracts2.Admin.GiftCards.Request.ListQuery.UpdatedAt?
        public var limit: Double?
        public var offset: Double?
        public var order: String?
        public var fields: String?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        public var withDeleted: Bool?

        @inline(never)
        public init(
            id: MedusaContracts2.Admin.GiftCards.Request.ListQuery.Id? = nil,
            customerId: MedusaContracts2.Admin.GiftCards.Request.ListQuery.CustomerId? = nil,
            createdAt: MedusaContracts2.Admin.GiftCards.Request.ListQuery.CreatedAt? = nil,
            updatedAt: MedusaContracts2.Admin.GiftCards.Request.ListQuery.UpdatedAt? = nil,
            limit: Double? = nil,
            offset: Double? = nil,
            order: String? = nil,
            fields: String? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            withDeleted: Bool? = nil
        ) {
            self.id = id
            self.customerId = customerId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.limit = limit
            self.offset = offset
            self.order = order
            self.fields = fields
            self.and = and
            self.or = or
            self.withDeleted = withDeleted
        }
    }
}

extension MedusaContracts2.Admin.GiftCards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var value: Double
        public var currencyCode: String
        public var expiresAt: String
        public var referenceId: String
        public var reference: String
        public var lineItemId: String
        public var customerId: String
        public var metadata: JSON

        public init(code: String, value: Double, currencyCode: String, expiresAt: String, referenceId: String, reference: String, lineItemId: String, customerId: String, metadata: JSON) {
            self.code = code
            self.value = value
            self.currencyCode = currencyCode
            self.expiresAt = expiresAt
            self.referenceId = referenceId
            self.reference = reference
            self.lineItemId = lineItemId
            self.customerId = customerId
            self.metadata = metadata
        }
    }
}

extension MedusaContracts2.Admin.GiftCards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var status: MedusaContracts2.Admin.GiftCards.Request.Update.Status?
        public var value: Double?
        public var customerId: String?
        public var currencyCode: String?
        public var note: String?
        public var expiresAt: String?
        public var metadata: JSON?

        public init(
            status: MedusaContracts2.Admin.GiftCards.Request.Update.Status? = nil,
            value: Double? = nil,
            customerId: String? = nil,
            currencyCode: String? = nil,
            note: String? = nil,
            expiresAt: String? = nil,
            metadata: JSON? = nil
        ) {
            self.status = status
            self.value = value
            self.customerId = customerId
            self.currencyCode = currencyCode
            self.note = note
            self.expiresAt = expiresAt
            self.metadata = metadata
        }
    }
}

extension MedusaContracts2.Admin.GiftCards.Request.ListQuery.Id {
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

extension MedusaContracts2.Admin.GiftCards.Request.ListQuery.CustomerId {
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

extension MedusaContracts2.Admin.GiftCards.Request.ListQuery.CreatedAt.Eq {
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

extension MedusaContracts2.Admin.GiftCards.Request.ListQuery.CreatedAt.Not {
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

extension MedusaContracts2.Admin.GiftCards.Request.ListQuery.CreatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.GiftCards.Request.ListQuery.CreatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts2.Admin.GiftCards.Request.ListQuery.UpdatedAt.Eq {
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

extension MedusaContracts2.Admin.GiftCards.Request.ListQuery.UpdatedAt.Not {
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

extension MedusaContracts2.Admin.GiftCards.Request.ListQuery.UpdatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.GiftCards.Request.ListQuery.UpdatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts2.Admin.GiftCards.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.GiftCards.Request.ListQuery {
    public indirect enum CustomerId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.GiftCards.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts2.Admin.GiftCards.Request.ListQuery.CreatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts2.Admin.GiftCards.Request.ListQuery.CreatedAt.Not?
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
            eq: MedusaContracts2.Admin.GiftCards.Request.ListQuery.CreatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts2.Admin.GiftCards.Request.ListQuery.CreatedAt.Not? = nil,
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

extension MedusaContracts2.Admin.GiftCards.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts2.Admin.GiftCards.Request.ListQuery.UpdatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts2.Admin.GiftCards.Request.ListQuery.UpdatedAt.Not?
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
            eq: MedusaContracts2.Admin.GiftCards.Request.ListQuery.UpdatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts2.Admin.GiftCards.Request.ListQuery.UpdatedAt.Not? = nil,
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

extension MedusaContracts2.Admin.GiftCards.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "redeemed": .redeemed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .redeemed: "redeemed"
        case .other(let value): value
        }
    }
}

extension MedusaContracts2.Admin.GiftCards.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case redeemed
        case other(String)
    }
}
