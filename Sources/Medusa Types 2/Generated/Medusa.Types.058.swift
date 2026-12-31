public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminReturn: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var orderId: String
        public var items: [Medusa.AdminReturnItem]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var orderVersion: Double
        public var displayId: Double
        public var receivedAt: String
        public var createdBy: String
        public var requestedAt: String
        public var status: Medusa.AdminReturn.Status?
        public var refundAmount: Double?
        public var exchangeId: String?
        public var locationId: String?
        public var claimId: String?
        public var noNotification: Bool?

        public init(
            id: String,
            orderId: String,
            items: [Medusa.AdminReturnItem],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            orderVersion: Double,
            displayId: Double,
            receivedAt: String,
            createdBy: String,
            requestedAt: String,
            status: Medusa.AdminReturn.Status? = nil,
            refundAmount: Double? = nil,
            exchangeId: String? = nil,
            locationId: String? = nil,
            claimId: String? = nil,
            noNotification: Bool? = nil
        ) {
            self.id = id
            self.orderId = orderId
            self.items = items
            self.createdAt = createdAt
            self.canceledAt = canceledAt
            self.orderVersion = orderVersion
            self.displayId = displayId
            self.receivedAt = receivedAt
            self.createdBy = createdBy
            self.requestedAt = requestedAt
            self.status = status
            self.refundAmount = refundAmount
            self.exchangeId = exchangeId
            self.locationId = locationId
            self.claimId = claimId
            self.noNotification = noNotification
        }
    }
}

extension Medusa.AdminReturn.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "requested": .requested
            case "received": .received
            case "partially_received": .partiallyReceived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .requested: "requested"
        case .received: "received"
        case .partiallyReceived: "partially_received"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminReturn {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case requested
        case received
        case partiallyReceived
        case other(String)
    }
}
