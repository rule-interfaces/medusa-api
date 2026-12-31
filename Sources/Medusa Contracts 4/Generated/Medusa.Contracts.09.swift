public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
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

extension MedusaContracts4.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Promotions: Promotions.Interface, Sendable {
        public protocol Interface {
            var ruleAttributeOptions: MedusaContracts4.Admin.Promotions.RuleAttributeOptions { get }
            var ruleValueOptions: MedusaContracts4.Admin.Promotions.RuleValueOptions { get }
            var buyRules: MedusaContracts4.Admin.Promotions.BuyRules { get }
            var rules: MedusaContracts4.Admin.Promotions.Rules { get }
            var targetRules: MedusaContracts4.Admin.Promotions.TargetRules { get }
            func list(_ query: MedusaContracts4.Admin.Promotions.Request.ListQuery) async throws(Medusa.Failure) -> MedusaContracts4.Admin.Promotions.Reply.List
            func create(
                _ query: MedusaContracts4.Admin.Promotions.Request.CreateQuery,
                _ request: MedusaContracts4.Admin.Promotions.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminPromotionResponse
            func get(id: String, _ query: MedusaContracts4.Admin.Promotions.Request.GetIdQuery) async throws(Medusa.Failure) -> Medusa.AdminPromotionResponse
            func update(
                id: String,
                _ query: MedusaContracts4.Admin.Promotions.Request.UpdateQuery,
                _ request: MedusaContracts4.Admin.Promotions.Request.Update
            ) async throws(Medusa.Failure) -> Medusa.AdminPromotionResponse
            func delete(id: String) async throws(Medusa.Failure) -> MedusaContracts4.Admin.Promotions.Reply.Delete
            func get(
                id: String,
                ruleType: String,
                _ query: MedusaContracts4.Admin.Promotions.Request.GetIdRuleTypeQuery
            ) async throws(Medusa.Failure) -> MedusaContracts4.Admin.Promotions.Reply.GetIdRuleType
        }
    }
}

extension MedusaContracts4.Admin.Promotions: HTTP.Interface {}

extension MedusaContracts4.Admin.Promotions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/promotions"
        HTTP.Query.form(MedusaContracts4.Admin.Promotions.Request.ListQuery.self)
    }
}

extension MedusaContracts4.Admin.Promotions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/promotions"
        HTTP.Query.form(MedusaContracts4.Admin.Promotions.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts4.Admin.Promotions.Request.Create.self)
    }
}

extension MedusaContracts4.Admin.Promotions.GetIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/promotions"
        \.id
        HTTP.Query.form(MedusaContracts4.Admin.Promotions.Request.GetIdQuery.self)
    }
}

extension MedusaContracts4.Admin.Promotions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/promotions"
        \.id
        HTTP.Query.form(MedusaContracts4.Admin.Promotions.Request.UpdateQuery.self)
        HTTP.Body.json(MedusaContracts4.Admin.Promotions.Request.Update.self)
    }
}

extension MedusaContracts4.Admin.Promotions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/promotions"
        \.id
    }
}

extension MedusaContracts4.Admin.Promotions.GetIdRuleType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("admin/promotions/rule-attribute-options/{}")
        "admin/promotions"
        \.id
        \.ruleType
        HTTP.Query.form(MedusaContracts4.Admin.Promotions.Request.GetIdRuleTypeQuery.self)
    }
}

extension MedusaContracts4.Admin.Promotions {
    public enum Request {}
}

extension MedusaContracts4.Admin.Promotions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var q: String?
        public var code: MedusaContracts4.Admin.Promotions.Request.ListQuery.Code?
        public var campaignId: MedusaContracts4.Admin.Promotions.Request.ListQuery.CampaignId?
        public var applicationMethod: MedusaContracts4.Admin.Promotions.Request.ListQuery.ApplicationMethod?
        public var createdAt: MedusaContracts4.Admin.Promotions.Request.ListQuery.CreatedAt?
        public var updatedAt: MedusaContracts4.Admin.Promotions.Request.ListQuery.UpdatedAt?
        public var deletedAt: MedusaContracts4.Admin.Promotions.Request.ListQuery.DeletedAt?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        public var withDeleted: Bool?
        public var id: MedusaContracts4.Admin.Promotions.Request.ListQuery.Id?

        @inline(never)
        public init(
            fields: String? = nil,
            offset: Double? = nil,
            limit: Double? = nil,
            order: String? = nil,
            q: String? = nil,
            code: MedusaContracts4.Admin.Promotions.Request.ListQuery.Code? = nil,
            campaignId: MedusaContracts4.Admin.Promotions.Request.ListQuery.CampaignId? = nil,
            applicationMethod: MedusaContracts4.Admin.Promotions.Request.ListQuery.ApplicationMethod? = nil,
            createdAt: MedusaContracts4.Admin.Promotions.Request.ListQuery.CreatedAt? = nil,
            updatedAt: MedusaContracts4.Admin.Promotions.Request.ListQuery.UpdatedAt? = nil,
            deletedAt: MedusaContracts4.Admin.Promotions.Request.ListQuery.DeletedAt? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            withDeleted: Bool? = nil,
            id: MedusaContracts4.Admin.Promotions.Request.ListQuery.Id? = nil
        ) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.q = q
            self.code = code
            self.campaignId = campaignId
            self.applicationMethod = applicationMethod
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.and = and
            self.or = or
            self.withDeleted = withDeleted
            self.id = id
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var type: MedusaContracts4.Admin.Promotions.Request.Create.TypeValue
        public var campaignId: String
        public var applicationMethod: MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod
        public var isAutomatic: Bool?
        public var campaign: MedusaContracts4.Admin.Promotions.Request.Create.Campaign?
        public var rules: [MedusaContracts4.Admin.Promotions.Request.Create.Rules]?
        public var additionalData: JSON?

        public init(
            code: String,
            type: MedusaContracts4.Admin.Promotions.Request.Create.TypeValue,
            campaignId: String,
            applicationMethod: MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod,
            isAutomatic: Bool? = nil,
            campaign: MedusaContracts4.Admin.Promotions.Request.Create.Campaign? = nil,
            rules: [MedusaContracts4.Admin.Promotions.Request.Create.Rules]? = nil,
            additionalData: JSON? = nil
        ) {
            self.code = code
            self.type = type
            self.campaignId = campaignId
            self.applicationMethod = applicationMethod
            self.isAutomatic = isAutomatic
            self.campaign = campaign
            self.rules = rules
            self.additionalData = additionalData
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var campaignId: String
        public var code: String?
        public var isAutomatic: Bool?
        public var type: MedusaContracts4.Admin.Promotions.Request.Update.TypeValue?
        public var applicationMethod: MedusaContracts4.Admin.Promotions.Request.Update.ApplicationMethod?
        public var additionalData: JSON?

        public init(
            campaignId: String,
            code: String? = nil,
            isAutomatic: Bool? = nil,
            type: MedusaContracts4.Admin.Promotions.Request.Update.TypeValue? = nil,
            applicationMethod: MedusaContracts4.Admin.Promotions.Request.Update.ApplicationMethod? = nil,
            additionalData: JSON? = nil
        ) {
            self.campaignId = campaignId
            self.code = code
            self.isAutomatic = isAutomatic
            self.type = type
            self.applicationMethod = applicationMethod
            self.additionalData = additionalData
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdRuleTypeQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var promotionType: MedusaContracts4.Admin.Promotions.Request.GetIdRuleTypeQuery.PromotionType?
        public var applicationMethodType: MedusaContracts4.Admin.Promotions.Request.GetIdRuleTypeQuery.ApplicationMethodType?
        public var applicationMethodTargetType: MedusaContracts4.Admin.Promotions.Request.GetIdRuleTypeQuery.ApplicationMethodTargetType?

        public init(
            fields: String? = nil,
            promotionType: MedusaContracts4.Admin.Promotions.Request.GetIdRuleTypeQuery.PromotionType? = nil,
            applicationMethodType: MedusaContracts4.Admin.Promotions.Request.GetIdRuleTypeQuery.ApplicationMethodType? = nil,
            applicationMethodTargetType: MedusaContracts4.Admin.Promotions.Request.GetIdRuleTypeQuery.ApplicationMethodTargetType? = nil
        ) {
            self.fields = fields
            self.promotionType = promotionType
            self.applicationMethodType = applicationMethodType
            self.applicationMethodTargetType = applicationMethodTargetType
        }
    }
}

extension MedusaContracts4.Admin.Promotions {
    public enum Reply {}
}

extension MedusaContracts4.Admin.Promotions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var promotions: [Medusa.AdminPromotion]

        public init(limit: Double, offset: Double, count: Double, promotions: [Medusa.AdminPromotion]) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.promotions = promotions
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Reply {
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

extension MedusaContracts4.Admin.Promotions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIdRuleType: Hashable, Sendable, JSON.Coded {
        public var rules: [Medusa.AdminPromotionRule]

        public init(rules: [Medusa.AdminPromotionRule]) {
            self.rules = rules
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.Code.CodeValue.Eq {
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

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.Code.CodeValue.Not {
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

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.Code.CodeValue {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.Code.CodeValue {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case not([String: String])
        case list([String])
    }
}

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.Code {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(MedusaContracts4.Admin.Promotions.Request.ListQuery.Code.CodeValue.fields, node) { return .code(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .code(let value): try MedusaContracts4.Admin.Promotions.Request.ListQuery.Code.CodeValue.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.Code {
    @Form(keys: .snake, arrays: .repeated)
    public struct CodeValue: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts4.Admin.Promotions.Request.ListQuery.Code.CodeValue.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts4.Admin.Promotions.Request.ListQuery.Code.CodeValue.Not?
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
            eq: MedusaContracts4.Admin.Promotions.Request.ListQuery.Code.CodeValue.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts4.Admin.Promotions.Request.ListQuery.Code.CodeValue.Not? = nil,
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

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.CampaignId {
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

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.ApplicationMethod.CurrencyCode {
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

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.ApplicationMethod {
    public indirect enum CurrencyCode: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.CreatedAt.Eq {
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

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.CreatedAt.Not {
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

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.CreatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.CreatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.UpdatedAt.Eq {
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

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.UpdatedAt.Not {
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

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.UpdatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.UpdatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.DeletedAt.Eq {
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

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.DeletedAt.Not {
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

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.DeletedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.DeletedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.Id.Object.Eq {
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

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.Id.Object.Not {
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

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.Id.Object {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.Id.Object {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.Id {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(MedusaContracts4.Admin.Promotions.Request.ListQuery.Id.Object.fields, node) { return .object(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .object(let value): try MedusaContracts4.Admin.Promotions.Request.ListQuery.Id.Object.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts4.Admin.Promotions.Request.ListQuery.Id {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts4.Admin.Promotions.Request.ListQuery.Id.Object.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts4.Admin.Promotions.Request.ListQuery.Id.Object.Not?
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
            eq: MedusaContracts4.Admin.Promotions.Request.ListQuery.Id.Object.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts4.Admin.Promotions.Request.ListQuery.Id.Object.Not? = nil,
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

extension MedusaContracts4.Admin.Promotions.Request.ListQuery {
    public indirect enum Code: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
        case code(MedusaContracts4.Admin.Promotions.Request.ListQuery.Code.CodeValue)
    }
}

extension MedusaContracts4.Admin.Promotions.Request.ListQuery {
    public indirect enum CampaignId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Promotions.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct ApplicationMethod: Hashable, Sendable, Form.Coded {
        public var currencyCode: MedusaContracts4.Admin.Promotions.Request.ListQuery.ApplicationMethod.CurrencyCode?

        public init(currencyCode: MedusaContracts4.Admin.Promotions.Request.ListQuery.ApplicationMethod.CurrencyCode? = nil) {
            self.currencyCode = currencyCode
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts4.Admin.Promotions.Request.ListQuery.CreatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts4.Admin.Promotions.Request.ListQuery.CreatedAt.Not?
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
            eq: MedusaContracts4.Admin.Promotions.Request.ListQuery.CreatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts4.Admin.Promotions.Request.ListQuery.CreatedAt.Not? = nil,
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

extension MedusaContracts4.Admin.Promotions.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts4.Admin.Promotions.Request.ListQuery.UpdatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts4.Admin.Promotions.Request.ListQuery.UpdatedAt.Not?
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
            eq: MedusaContracts4.Admin.Promotions.Request.ListQuery.UpdatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts4.Admin.Promotions.Request.ListQuery.UpdatedAt.Not? = nil,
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

extension MedusaContracts4.Admin.Promotions.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeletedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts4.Admin.Promotions.Request.ListQuery.DeletedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts4.Admin.Promotions.Request.ListQuery.DeletedAt.Not?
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
            eq: MedusaContracts4.Admin.Promotions.Request.ListQuery.DeletedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts4.Admin.Promotions.Request.ListQuery.DeletedAt.Not? = nil,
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

extension MedusaContracts4.Admin.Promotions.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
        case object(MedusaContracts4.Admin.Promotions.Request.ListQuery.Id.Object)
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "buyget": .buyget
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .buyget: "buyget"
        case .other(let value): value
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create.Campaign.Budget.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "spend": .spend
            case "usage": .usage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .spend: "spend"
        case .usage: "usage"
        case .other(let value): value
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create.Campaign.Budget {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case spend
        case usage
        case other(String)
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create.Campaign {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Budget: Hashable, Sendable, JSON.Coded {
        public var type: MedusaContracts4.Admin.Promotions.Request.Create.Campaign.Budget.TypeValue
        public var limit: Double
        public var currencyCode: String

        public init(type: MedusaContracts4.Admin.Promotions.Request.Create.Campaign.Budget.TypeValue, limit: Double, currencyCode: String) {
            self.type = type
            self.limit = limit
            self.currencyCode = currencyCode
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed": .fixed
            case "percentage": .percentage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixed: "fixed"
        case .percentage: "percentage"
        case .other(let value): value
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.TargetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "order": .order
            case "shipping_methods": .shippingMethods
            case "items": .items
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .order: "order"
        case .shippingMethods: "shipping_methods"
        case .items: "items"
        case .other(let value): value
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.Allocation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "each": .each
            case "across": .across
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .each: "each"
        case .across: "across"
        case .other(let value): value
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.TargetRules.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gte": .gte
            case "lte": .lte
            case "gt": .gt
            case "lt": .lt
            case "eq": .eq
            case "ne": .ne
            case "in": .`in`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gte: "gte"
        case .lte: "lte"
        case .gt: "gt"
        case .lt: "lt"
        case .eq: "eq"
        case .ne: "ne"
        case .`in`: "in"
        case .other(let value): value
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.TargetRules.Values {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.TargetRules {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gte
        case lte
        case gt
        case lt
        case eq
        case ne
        case `in`
        case other(String)
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.TargetRules {
    public enum Values: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.BuyRules.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gte": .gte
            case "lte": .lte
            case "gt": .gt
            case "lt": .lt
            case "eq": .eq
            case "ne": .ne
            case "in": .`in`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gte: "gte"
        case .lte: "lte"
        case .gt: "gt"
        case .lt: "lt"
        case .eq: "eq"
        case .ne: "ne"
        case .`in`: "in"
        case .other(let value): value
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.BuyRules.Values {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.BuyRules {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gte
        case lte
        case gt
        case lt
        case eq
        case ne
        case `in`
        case other(String)
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.BuyRules {
    public enum Values: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case percentage
        case other(String)
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod {
    public enum TargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case order
        case shippingMethods
        case items
        case other(String)
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod {
    public enum Allocation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case each
        case across
        case other(String)
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetRules: Hashable, Sendable, JSON.Coded {
        public var `operator`: MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.TargetRules.Operator
        public var description: String
        public var attribute: String
        public var values: MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.TargetRules.Values

        public init(
            operator: MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.TargetRules.Operator,
            description: String,
            attribute: String,
            values: MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.TargetRules.Values
        ) {
            self.`operator` = `operator`
            self.description = description
            self.attribute = attribute
            self.values = values
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuyRules: Hashable, Sendable, JSON.Coded {
        public var `operator`: MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.BuyRules.Operator
        public var description: String
        public var attribute: String
        public var values: MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.BuyRules.Values

        public init(
            operator: MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.BuyRules.Operator,
            description: String,
            attribute: String,
            values: MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.BuyRules.Values
        ) {
            self.`operator` = `operator`
            self.description = description
            self.attribute = attribute
            self.values = values
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create.Rules.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gte": .gte
            case "lte": .lte
            case "gt": .gt
            case "lt": .lt
            case "eq": .eq
            case "ne": .ne
            case "in": .`in`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gte: "gte"
        case .lte: "lte"
        case .gt: "gt"
        case .lt: "lt"
        case .eq: "eq"
        case .ne: "ne"
        case .`in`: "in"
        case .other(let value): value
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create.Rules.Values {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create.Rules {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gte
        case lte
        case gt
        case lt
        case eq
        case ne
        case `in`
        case other(String)
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create.Rules {
    public enum Values: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case buyget
        case other(String)
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Campaign: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var campaignIdentifier: String
        public var description: String
        public var budget: MedusaContracts4.Admin.Promotions.Request.Create.Campaign.Budget
        public var startsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            name: String,
            campaignIdentifier: String,
            description: String,
            budget: MedusaContracts4.Admin.Promotions.Request.Create.Campaign.Budget,
            startsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.name = name
            self.campaignIdentifier = campaignIdentifier
            self.description = description
            self.budget = budget
            self.startsAt = startsAt
            self.endsAt = endsAt
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationMethod: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var value: Double
        public var currencyCode: String
        public var maxQuantity: Double
        public var type: MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.TypeValue
        public var targetType: MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.TargetType
        public var applyToQuantity: Double
        public var buyRulesMinQuantity: Double
        public var allocation: MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.Allocation?
        public var targetRules: [MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.TargetRules]?
        public var buyRules: [MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.BuyRules]?

        public init(
            description: String,
            value: Double,
            currencyCode: String,
            maxQuantity: Double,
            type: MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.TypeValue,
            targetType: MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.TargetType,
            applyToQuantity: Double,
            buyRulesMinQuantity: Double,
            allocation: MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.Allocation? = nil,
            targetRules: [MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.TargetRules]? = nil,
            buyRules: [MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.BuyRules]? = nil
        ) {
            self.description = description
            self.value = value
            self.currencyCode = currencyCode
            self.maxQuantity = maxQuantity
            self.type = type
            self.targetType = targetType
            self.applyToQuantity = applyToQuantity
            self.buyRulesMinQuantity = buyRulesMinQuantity
            self.allocation = allocation
            self.targetRules = targetRules
            self.buyRules = buyRules
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var `operator`: MedusaContracts4.Admin.Promotions.Request.Create.Rules.Operator
        public var description: String
        public var attribute: String
        public var values: MedusaContracts4.Admin.Promotions.Request.Create.Rules.Values

        public init(
            operator: MedusaContracts4.Admin.Promotions.Request.Create.Rules.Operator,
            description: String,
            attribute: String,
            values: MedusaContracts4.Admin.Promotions.Request.Create.Rules.Values
        ) {
            self.`operator` = `operator`
            self.description = description
            self.attribute = attribute
            self.values = values
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Update.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "buyget": .buyget
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .buyget: "buyget"
        case .other(let value): value
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Update.ApplicationMethod.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed": .fixed
            case "percentage": .percentage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixed: "fixed"
        case .percentage: "percentage"
        case .other(let value): value
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Update.ApplicationMethod.TargetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "order": .order
            case "shipping_methods": .shippingMethods
            case "items": .items
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .order: "order"
        case .shippingMethods: "shipping_methods"
        case .items: "items"
        case .other(let value): value
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Update.ApplicationMethod.Allocation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "each": .each
            case "across": .across
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .each: "each"
        case .across: "across"
        case .other(let value): value
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Update.ApplicationMethod {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case percentage
        case other(String)
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Update.ApplicationMethod {
    public enum TargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case order
        case shippingMethods
        case items
        case other(String)
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Update.ApplicationMethod {
    public enum Allocation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case each
        case across
        case other(String)
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case buyget
        case other(String)
    }
}

extension MedusaContracts4.Admin.Promotions.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationMethod: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var description: String
        public var maxQuantity: Double
        public var currencyCode: String
        public var applyToQuantity: Double
        public var buyRulesMinQuantity: Double
        public var value: Double?
        public var type: MedusaContracts4.Admin.Promotions.Request.Update.ApplicationMethod.TypeValue?
        public var targetType: MedusaContracts4.Admin.Promotions.Request.Update.ApplicationMethod.TargetType?
        public var allocation: MedusaContracts4.Admin.Promotions.Request.Update.ApplicationMethod.Allocation?

        public init(
            id: String,
            description: String,
            maxQuantity: Double,
            currencyCode: String,
            applyToQuantity: Double,
            buyRulesMinQuantity: Double,
            value: Double? = nil,
            type: MedusaContracts4.Admin.Promotions.Request.Update.ApplicationMethod.TypeValue? = nil,
            targetType: MedusaContracts4.Admin.Promotions.Request.Update.ApplicationMethod.TargetType? = nil,
            allocation: MedusaContracts4.Admin.Promotions.Request.Update.ApplicationMethod.Allocation? = nil
        ) {
            self.id = id
            self.description = description
            self.maxQuantity = maxQuantity
            self.currencyCode = currencyCode
            self.applyToQuantity = applyToQuantity
            self.buyRulesMinQuantity = buyRulesMinQuantity
            self.value = value
            self.type = type
            self.targetType = targetType
            self.allocation = allocation
        }
    }
}

extension MedusaContracts4.Admin.Promotions.Request.GetIdRuleTypeQuery.PromotionType {
    public var description: String { rawValue }
}

extension MedusaContracts4.Admin.Promotions.Request.GetIdRuleTypeQuery.ApplicationMethodType {
    public var description: String { rawValue }
}

extension MedusaContracts4.Admin.Promotions.Request.GetIdRuleTypeQuery.ApplicationMethodTargetType {
    public var description: String { rawValue }
}

extension MedusaContracts4.Admin.Promotions.Request.GetIdRuleTypeQuery {
    public enum PromotionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
        case buyget
    }
}

extension MedusaContracts4.Admin.Promotions.Request.GetIdRuleTypeQuery {
    public enum ApplicationMethodType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case percentage
    }
}

extension MedusaContracts4.Admin.Promotions.Request.GetIdRuleTypeQuery {
    public enum ApplicationMethodTargetType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case items
        case shippingMethods = "shipping_methods"
        case order
    }
}
