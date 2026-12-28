public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminClaim: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var orderId: String
        public var claimItems: [Medusa.BaseClaimItem]
        public var additionalItems: [Medusa.BaseClaimItem]
        public var `return`: Medusa.AdminReturn
        public var displayId: Double
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var order: Medusa.AdminOrder
        public var type: Medusa.AdminClaim.TypeValue
        public var orderVersion: String
        public var canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var returnId: String?
        public var noNotification: Bool?
        public var refundAmount: Double?
        public var shippingMethods: [Medusa.AdminOrderShippingMethod]?
        public var transactions: [Medusa.BaseOrderTransaction]?
        public var metadata: JSON?
        public var createdBy: String?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            id: String,
            orderId: String,
            claimItems: [Medusa.BaseClaimItem],
            additionalItems: [Medusa.BaseClaimItem],
            return: Medusa.AdminReturn,
            displayId: Double,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            order: Medusa.AdminOrder,
            type: Medusa.AdminClaim.TypeValue,
            orderVersion: String,
            canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            returnId: String? = nil,
            noNotification: Bool? = nil,
            refundAmount: Double? = nil,
            shippingMethods: [Medusa.AdminOrderShippingMethod]? = nil,
            transactions: [Medusa.BaseOrderTransaction]? = nil,
            metadata: JSON? = nil,
            createdBy: String? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.orderId = orderId
            self.claimItems = claimItems
            self.additionalItems = additionalItems
            self.`return` = `return`
            self.displayId = displayId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.order = order
            self.type = type
            self.orderVersion = orderVersion
            self.canceledAt = canceledAt
            self.returnId = returnId
            self.noNotification = noNotification
            self.refundAmount = refundAmount
            self.shippingMethods = shippingMethods
            self.transactions = transactions
            self.metadata = metadata
            self.createdBy = createdBy
            self.deletedAt = deletedAt
        }
    }
}

extension Medusa.AdminClaim.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "replace": .replace
            case "refund": .refund
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .replace: "replace"
        case .refund: "refund"
        case .other(let value): value
        }
    }
}

extension Medusa.AdminClaim {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case replace
        case refund
        case other(String)
    }
}
