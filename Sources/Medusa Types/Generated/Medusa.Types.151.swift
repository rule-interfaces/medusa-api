public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreReturn: Hashable, Sendable, JSON.Coded {
        public var items: [Medusa.StoreReturnItem]
        public var id: String
        public var displayId: Double
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var orderId: String
        public var canceledAt: String
        public var receivedAt: String
        public var createdBy: String
        public var requestedAt: String
        public var status: Medusa.StoreReturn.Status?
        public var locationId: String?
        public var exchangeId: String?
        public var claimId: String?
        public var refundAmount: Double?

        public init(
            items: [Medusa.StoreReturnItem],
            id: String,
            displayId: Double,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            orderId: String,
            canceledAt: String,
            receivedAt: String,
            createdBy: String,
            requestedAt: String,
            status: Medusa.StoreReturn.Status? = nil,
            locationId: String? = nil,
            exchangeId: String? = nil,
            claimId: String? = nil,
            refundAmount: Double? = nil
        ) {
            self.items = items
            self.id = id
            self.displayId = displayId
            self.createdAt = createdAt
            self.orderId = orderId
            self.canceledAt = canceledAt
            self.receivedAt = receivedAt
            self.createdBy = createdBy
            self.requestedAt = requestedAt
            self.status = status
            self.locationId = locationId
            self.exchangeId = exchangeId
            self.claimId = claimId
            self.refundAmount = refundAmount
        }
    }
}

extension Medusa.StoreReturn.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "received": .received
            case "canceled": .canceled
            case "requested": .requested
            case "open": .open
            case "partially_received": .partiallyReceived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .received: "received"
        case .canceled: "canceled"
        case .requested: "requested"
        case .open: "open"
        case .partiallyReceived: "partially_received"
        case .other(let value): value
        }
    }
}

extension Medusa.StoreReturn {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case received
        case canceled
        case requested
        case open
        case partiallyReceived
        case other(String)
    }
}
