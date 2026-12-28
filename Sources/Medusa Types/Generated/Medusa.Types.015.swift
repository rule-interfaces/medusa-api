public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminExchange: Hashable, Sendable, JSON.Coded {
        public var orderId: String
        public var returnItems: [Medusa.AdminReturnItem]
        public var additionalItems: [Medusa.BaseExchangeItem]
        public var id: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var noNotification: Bool?
        public var differenceDue: Double?
        public var `return`: Medusa.AdminReturn?
        public var returnId: String?
        public var displayId: String?
        public var shippingMethods: [Medusa.BaseOrderShippingMethod]?
        public var transactions: [Medusa.BaseOrderTransaction]?
        public var metadata: JSON?
        public var orderVersion: String?
        public var createdBy: String?
        public var order: Medusa.BaseOrder?
        public var allowBackorder: Bool?

        @inline(never)
        public init(
            orderId: String,
            returnItems: [Medusa.AdminReturnItem],
            additionalItems: [Medusa.BaseExchangeItem],
            id: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            noNotification: Bool? = nil,
            differenceDue: Double? = nil,
            return: Medusa.AdminReturn? = nil,
            returnId: String? = nil,
            displayId: String? = nil,
            shippingMethods: [Medusa.BaseOrderShippingMethod]? = nil,
            transactions: [Medusa.BaseOrderTransaction]? = nil,
            metadata: JSON? = nil,
            orderVersion: String? = nil,
            createdBy: String? = nil,
            order: Medusa.BaseOrder? = nil,
            allowBackorder: Bool? = nil
        ) {
            self.orderId = orderId
            self.returnItems = returnItems
            self.additionalItems = additionalItems
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.canceledAt = canceledAt
            self.deletedAt = deletedAt
            self.noNotification = noNotification
            self.differenceDue = differenceDue
            self.`return` = `return`
            self.returnId = returnId
            self.displayId = displayId
            self.shippingMethods = shippingMethods
            self.transactions = transactions
            self.metadata = metadata
            self.orderVersion = orderVersion
            self.createdBy = createdBy
            self.order = order
            self.allowBackorder = allowBackorder
        }
    }
}
