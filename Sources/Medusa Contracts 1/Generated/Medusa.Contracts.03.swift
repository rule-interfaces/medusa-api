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

extension MedusaContracts1.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Campaigns: Campaigns.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MedusaContracts1.Admin.Campaigns.Request.ListQuery) async throws(Medusa.Failure) -> MedusaContracts1.Admin.Campaigns.Reply.List
            func create(
                _ query: MedusaContracts1.Admin.Campaigns.Request.CreateQuery,
                _ request: MedusaContracts1.Admin.Campaigns.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminCampaignResponse
            func get(id: String, _ query: MedusaContracts1.Admin.Campaigns.Request.GetQuery) async throws(Medusa.Failure) -> Medusa.AdminCampaignResponse
            func update(
                id: String,
                _ query: MedusaContracts1.Admin.Campaigns.Request.UpdateQuery,
                _ request: MedusaContracts1.Admin.Campaigns.Request.Update
            ) async throws(Medusa.Failure) -> Medusa.AdminCampaignResponse
            func delete(id: String) async throws(Medusa.Failure) -> MedusaContracts1.Admin.Campaigns.Reply.Delete
            func promotions(
                id: String,
                _ query: MedusaContracts1.Admin.Campaigns.Request.PromotionsQuery,
                _ request: MedusaContracts1.Admin.Campaigns.Request.Promotions
            ) async throws(Medusa.Failure) -> Medusa.AdminCampaignResponse
        }
    }
}

extension MedusaContracts1.Admin.Campaigns: HTTP.Interface {}

extension MedusaContracts1.Admin.Campaigns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/campaigns"
        HTTP.Query.form(MedusaContracts1.Admin.Campaigns.Request.ListQuery.self)
    }
}

extension MedusaContracts1.Admin.Campaigns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/campaigns"
        HTTP.Query.form(MedusaContracts1.Admin.Campaigns.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts1.Admin.Campaigns.Request.Create.self)
    }
}

extension MedusaContracts1.Admin.Campaigns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/campaigns"
        \.id
        HTTP.Query.form(MedusaContracts1.Admin.Campaigns.Request.GetQuery.self)
    }
}

extension MedusaContracts1.Admin.Campaigns.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/campaigns"
        \.id
        HTTP.Query.form(MedusaContracts1.Admin.Campaigns.Request.UpdateQuery.self)
        HTTP.Body.json(MedusaContracts1.Admin.Campaigns.Request.Update.self)
    }
}

extension MedusaContracts1.Admin.Campaigns.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/campaigns"
        \.id
    }
}

extension MedusaContracts1.Admin.Campaigns.Promotions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/campaigns"
        \.id
        "promotions"
        HTTP.Query.form(MedusaContracts1.Admin.Campaigns.Request.PromotionsQuery.self)
        HTTP.Body.json(MedusaContracts1.Admin.Campaigns.Request.Promotions.self)
    }
}

extension MedusaContracts1.Admin.Campaigns {
    public enum Request {}
}

extension MedusaContracts1.Admin.Campaigns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var withDeleted: Bool?
        public var q: String?
        public var campaignIdentifier: String?
        public var budget: MedusaContracts1.Admin.Campaigns.Request.ListQuery.Budget?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?

        public init(
            fields: String? = nil,
            offset: Double? = nil,
            limit: Double? = nil,
            order: String? = nil,
            withDeleted: Bool? = nil,
            q: String? = nil,
            campaignIdentifier: String? = nil,
            budget: MedusaContracts1.Admin.Campaigns.Request.ListQuery.Budget? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil
        ) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.withDeleted = withDeleted
            self.q = q
            self.campaignIdentifier = campaignIdentifier
            self.budget = budget
            self.and = and
            self.or = or
        }
    }
}

extension MedusaContracts1.Admin.Campaigns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts1.Admin.Campaigns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var campaignIdentifier: String
        public var description: String
        public var budget: MedusaContracts1.Admin.Campaigns.Request.Create.Budget
        public var startsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var promotions: [MedusaContracts1.Admin.Campaigns.Request.Create.Promotions]?
        public var additionalData: JSON?

        public init(
            name: String,
            campaignIdentifier: String,
            description: String,
            budget: MedusaContracts1.Admin.Campaigns.Request.Create.Budget,
            startsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            promotions: [MedusaContracts1.Admin.Campaigns.Request.Create.Promotions]? = nil,
            additionalData: JSON? = nil
        ) {
            self.name = name
            self.campaignIdentifier = campaignIdentifier
            self.description = description
            self.budget = budget
            self.startsAt = startsAt
            self.endsAt = endsAt
            self.promotions = promotions
            self.additionalData = additionalData
        }
    }
}

extension MedusaContracts1.Admin.Campaigns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts1.Admin.Campaigns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts1.Admin.Campaigns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var startsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String?
        public var campaignIdentifier: String?
        public var budget: MedusaContracts1.Admin.Campaigns.Request.Update.Budget?
        public var promotions: [MedusaContracts1.Admin.Campaigns.Request.Update.Promotions]?
        public var additionalData: JSON?

        public init(
            description: String,
            startsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String? = nil,
            campaignIdentifier: String? = nil,
            budget: MedusaContracts1.Admin.Campaigns.Request.Update.Budget? = nil,
            promotions: [MedusaContracts1.Admin.Campaigns.Request.Update.Promotions]? = nil,
            additionalData: JSON? = nil
        ) {
            self.description = description
            self.startsAt = startsAt
            self.endsAt = endsAt
            self.name = name
            self.campaignIdentifier = campaignIdentifier
            self.budget = budget
            self.promotions = promotions
            self.additionalData = additionalData
        }
    }
}

extension MedusaContracts1.Admin.Campaigns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PromotionsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts1.Admin.Campaigns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Promotions: Hashable, Sendable, JSON.Coded {
        public var add: [String]?
        public var remove: [String]?

        public init(add: [String]? = nil, remove: [String]? = nil) {
            self.add = add
            self.remove = remove
        }
    }
}

extension MedusaContracts1.Admin.Campaigns {
    public enum Reply {}
}

extension MedusaContracts1.Admin.Campaigns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var campaigns: [Medusa.CampaignResponse]

        public init(limit: Double, offset: Double, count: Double, campaigns: [Medusa.CampaignResponse]) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.campaigns = campaigns
        }
    }
}

extension MedusaContracts1.Admin.Campaigns.Reply {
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

extension MedusaContracts1.Admin.Campaigns.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct Budget: Hashable, Sendable, Form.Coded {
        public var currencyCode: String?

        public init(currencyCode: String? = nil) {
            self.currencyCode = currencyCode
        }
    }
}

extension MedusaContracts1.Admin.Campaigns.Request.Create.Budget.TypeValue {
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

extension MedusaContracts1.Admin.Campaigns.Request.Create.Budget {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case spend
        case usage
        case other(String)
    }
}

extension MedusaContracts1.Admin.Campaigns.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Budget: Hashable, Sendable, JSON.Coded {
        public var type: MedusaContracts1.Admin.Campaigns.Request.Create.Budget.TypeValue
        public var limit: Double
        public var currencyCode: String

        public init(type: MedusaContracts1.Admin.Campaigns.Request.Create.Budget.TypeValue, limit: Double, currencyCode: String) {
            self.type = type
            self.limit = limit
            self.currencyCode = currencyCode
        }
    }
}

extension MedusaContracts1.Admin.Campaigns.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Promotions: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension MedusaContracts1.Admin.Campaigns.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Budget: Hashable, Sendable, JSON.Coded {
        public var limit: Double

        public init(limit: Double) {
            self.limit = limit
        }
    }
}

extension MedusaContracts1.Admin.Campaigns.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Promotions: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
