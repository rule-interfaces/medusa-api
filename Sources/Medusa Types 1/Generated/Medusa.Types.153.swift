public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminCampaign: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var description: String
        public var currency: String
        public var campaignIdentifier: String
        public var startsAt: String
        public var endsAt: String
        public var budget: Medusa.AdminCampaign.Budget
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: String,
            name: String,
            description: String,
            currency: String,
            campaignIdentifier: String,
            startsAt: String,
            endsAt: String,
            budget: Medusa.AdminCampaign.Budget,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.currency = currency
            self.campaignIdentifier = campaignIdentifier
            self.startsAt = startsAt
            self.endsAt = endsAt
            self.budget = budget
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
        }
    }
}

extension Medusa.AdminCampaign.Budget.TypeValue {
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

extension Medusa.AdminCampaign.Budget {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case spend
        case usage
        case other(String)
    }
}

extension Medusa.AdminCampaign {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Budget: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Medusa.AdminCampaign.Budget.TypeValue
        public var currencyCode: String
        public var limit: Double
        public var used: Double
        public var attribute: String

        public init(id: String, type: Medusa.AdminCampaign.Budget.TypeValue, currencyCode: String, limit: Double, used: Double, attribute: String) {
            self.id = id
            self.type = type
            self.currencyCode = currencyCode
            self.limit = limit
            self.used = used
            self.attribute = attribute
        }
    }
}
