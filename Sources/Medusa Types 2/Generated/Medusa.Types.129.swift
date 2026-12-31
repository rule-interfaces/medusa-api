public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminOrderChange: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var version: Double
        public var orderId: String
        public var returnId: String
        public var exchangeId: String
        public var claimId: String
        public var order: Medusa.AdminOrder
        public var returnOrder: Medusa.AdminReturn
        public var exchange: Medusa.AdminExchange
        public var claim: Medusa.Indirect<Medusa.AdminClaim>
        public var actions: [Medusa.AdminOrderChangeAction]
        public var status: Medusa.AdminOrderChange.Status
        public var requestedBy: String
        public var requestedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var confirmedBy: String
        public var confirmedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var declinedBy: String
        public var declinedReason: String
        public var metadata: JSON
        public var declinedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var canceledBy: String
        public var canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var internalNote: String
        public var changeType: Medusa.AdminOrderChange.ChangeType?
        public var carryOverPromotions: Bool?
        public var noNotification: Bool?

        @inline(never)
        public init(
            id: String,
            version: Double,
            orderId: String,
            returnId: String,
            exchangeId: String,
            claimId: String,
            order: Medusa.AdminOrder,
            returnOrder: Medusa.AdminReturn,
            exchange: Medusa.AdminExchange,
            claim: Medusa.Indirect<Medusa.AdminClaim>,
            actions: [Medusa.AdminOrderChangeAction],
            status: Medusa.AdminOrderChange.Status,
            requestedBy: String,
            requestedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            confirmedBy: String,
            confirmedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            declinedBy: String,
            declinedReason: String,
            metadata: JSON,
            declinedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            canceledBy: String,
            canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            internalNote: String,
            changeType: Medusa.AdminOrderChange.ChangeType? = nil,
            carryOverPromotions: Bool? = nil,
            noNotification: Bool? = nil
        ) {
            self.id = id
            self.version = version
            self.orderId = orderId
            self.returnId = returnId
            self.exchangeId = exchangeId
            self.claimId = claimId
            self.order = order
            self.returnOrder = returnOrder
            self.exchange = exchange
            self.claim = claim
            self.actions = actions
            self.status = status
            self.requestedBy = requestedBy
            self.requestedAt = requestedAt
            self.confirmedBy = confirmedBy
            self.confirmedAt = confirmedAt
            self.declinedBy = declinedBy
            self.declinedReason = declinedReason
            self.metadata = metadata
            self.declinedAt = declinedAt
            self.canceledBy = canceledBy
            self.canceledAt = canceledAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.createdBy = createdBy
            self.internalNote = internalNote
            self.changeType = changeType
            self.carryOverPromotions = carryOverPromotions
            self.noNotification = noNotification
        }
    }
}

extension Medusa.AdminOrderChange.ChangeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "return": .`return`
            case "exchange": .exchange
            case "claim": .claim
            case "edit": .edit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`return`: "return"
        case .exchange: "exchange"
        case .claim: "claim"
        case .edit: "edit"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminOrderChange.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "requested": .requested
            case "pending": .pending
            case "confirmed": .confirmed
            case "declined": .declined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .requested: "requested"
        case .pending: "pending"
        case .confirmed: "confirmed"
        case .declined: "declined"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminOrderChange {
    public enum ChangeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `return`
        case exchange
        case claim
        case edit
        case other(String)
    }
}

extension Medusa.AdminOrderChange {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case requested
        case pending
        case confirmed
        case declined
        case other(String)
    }
}
