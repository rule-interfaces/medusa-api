public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminPromotion: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var applicationMethod: Medusa.AdminApplicationMethod?
        public var rules: [Medusa.AdminPromotionRule]?
        public var code: String?
        public var type: Medusa.AdminPromotion.TypeValue?
        public var isAutomatic: Bool?
        public var campaignId: String?
        public var campaign: Medusa.AdminCampaign?
        public var status: Medusa.AdminPromotion.Status?
        public var isTaxInclusive: Bool?
        public var limit: Double?
        public var used: Double?
        public var metadata: JSON?

        @inline(never)
        public init(
            id: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            applicationMethod: Medusa.AdminApplicationMethod? = nil,
            rules: [Medusa.AdminPromotionRule]? = nil,
            code: String? = nil,
            type: Medusa.AdminPromotion.TypeValue? = nil,
            isAutomatic: Bool? = nil,
            campaignId: String? = nil,
            campaign: Medusa.AdminCampaign? = nil,
            status: Medusa.AdminPromotion.Status? = nil,
            isTaxInclusive: Bool? = nil,
            limit: Double? = nil,
            used: Double? = nil,
            metadata: JSON? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.applicationMethod = applicationMethod
            self.rules = rules
            self.code = code
            self.type = type
            self.isAutomatic = isAutomatic
            self.campaignId = campaignId
            self.campaign = campaign
            self.status = status
            self.isTaxInclusive = isTaxInclusive
            self.limit = limit
            self.used = used
            self.metadata = metadata
        }
    }
}

extension Medusa.AdminPromotion.TypeValue {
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

extension Medusa.AdminPromotion.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminPromotion {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case buyget
        case other(String)
    }
}

extension Medusa.AdminPromotion {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case active
        case inactive
        case other(String)
    }
}
