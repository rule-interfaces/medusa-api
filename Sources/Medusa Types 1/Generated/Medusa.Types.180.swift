public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminPriceList: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var title: String
        public var description: String
        public var rules: JSON
        public var startsAt: String
        public var endsAt: String
        public var status: Medusa.AdminPriceList.Status
        public var type: Medusa.AdminPriceList.TypeValue
        public var prices: [Medusa.AdminPriceListPrice]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var metadata: JSON

        public init(
            id: String,
            title: String,
            description: String,
            rules: JSON,
            startsAt: String,
            endsAt: String,
            status: Medusa.AdminPriceList.Status,
            type: Medusa.AdminPriceList.TypeValue,
            prices: [Medusa.AdminPriceListPrice],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            metadata: JSON
        ) {
            self.id = id
            self.title = title
            self.description = description
            self.rules = rules
            self.startsAt = startsAt
            self.endsAt = endsAt
            self.status = status
            self.type = type
            self.prices = prices
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.metadata = metadata
        }
    }
}

extension Medusa.AdminPriceList.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "active": .active
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .active: "active"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminPriceList.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sale": .sale
            case "override": .override
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sale: "sale"
        case .override: "override"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminPriceList {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case active
        case other(String)
    }
}

extension Medusa.AdminPriceList {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sale
        case override
        case other(String)
    }
}
