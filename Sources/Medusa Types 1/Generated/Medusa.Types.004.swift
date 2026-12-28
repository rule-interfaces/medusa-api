public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var description: String
        public var currency: String
        public var campaignIdentifier: String
        public var startsAt: String
        public var endsAt: String
        public var budget: Medusa.CampaignResponse.Budget

        public init(id: String, name: String, description: String, currency: String, campaignIdentifier: String, startsAt: String, endsAt: String, budget: Medusa.CampaignResponse.Budget) {
            self.id = id
            self.name = name
            self.description = description
            self.currency = currency
            self.campaignIdentifier = campaignIdentifier
            self.startsAt = startsAt
            self.endsAt = endsAt
            self.budget = budget
        }
    }
}

extension Medusa.CampaignResponse.Budget.TypeValue {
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

extension Medusa.CampaignResponse.Budget {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case spend
        case usage
        case other(String)
    }
}

extension Medusa.CampaignResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Budget: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Medusa.CampaignResponse.Budget.TypeValue
        public var currencyCode: String
        public var limit: Double
        public var used: Double

        public init(id: String, type: Medusa.CampaignResponse.Budget.TypeValue, currencyCode: String, limit: Double, used: Double) {
            self.id = id
            self.type = type
            self.currencyCode = currencyCode
            self.limit = limit
            self.used = used
        }
    }
}
