public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Order: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var version: Double
        public var status: Medusa.Order.Status
        public var currencyCode: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var originalItemTotal: Double
        public var originalItemSubtotal: Double
        public var originalItemTaxTotal: Double
        public var itemTotal: Double
        public var itemSubtotal: Double
        public var itemTaxTotal: Double
        public var originalTotal: Double
        public var originalSubtotal: Double
        public var originalTaxTotal: Double
        public var total: Double
        public var subtotal: Double
        public var taxTotal: Double
        public var discountSubtotal: Double
        public var discountTotal: Double
        public var discountTaxTotal: Double
        public var giftCardTotal: Double
        public var giftCardTaxTotal: Double
        public var shippingTotal: Double
        public var shippingSubtotal: Double
        public var shippingTaxTotal: Double
        public var originalShippingTotal: Double
        public var originalShippingSubtotal: Double
        public var originalShippingTaxTotal: Double
        public var displayId: Double
        public var creditLineTotal: Double
        public var itemDiscountTotal: Double
        public var shippingDiscountTotal: Double
        public var orderChange: JSON?
        public var regionId: String?
        public var customerId: String?
        public var salesChannelId: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var shippingAddress: Medusa.OrderAddress?
        public var billingAddress: Medusa.OrderAddress?
        public var items: [Medusa.OrderLineItem]?
        public var shippingMethods: [Medusa.OrderShippingMethod]?
        public var transactions: [Medusa.OrderTransaction]?
        public var summary: Medusa.Order.Summary?
        public var metadata: JSON?
        public var canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var creditLines: [Medusa.OrderCreditLine]?
        public var isDraftOrder: Bool?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customDisplayId: String?
        public var locale: String?

        @inline(never)
        public init(
            id: String,
            version: Double,
            status: Medusa.Order.Status,
            currencyCode: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            originalItemTotal: Double,
            originalItemSubtotal: Double,
            originalItemTaxTotal: Double,
            itemTotal: Double,
            itemSubtotal: Double,
            itemTaxTotal: Double,
            originalTotal: Double,
            originalSubtotal: Double,
            originalTaxTotal: Double,
            total: Double,
            subtotal: Double,
            taxTotal: Double,
            discountSubtotal: Double,
            discountTotal: Double,
            discountTaxTotal: Double,
            giftCardTotal: Double,
            giftCardTaxTotal: Double,
            shippingTotal: Double,
            shippingSubtotal: Double,
            shippingTaxTotal: Double,
            originalShippingTotal: Double,
            originalShippingSubtotal: Double,
            originalShippingTaxTotal: Double,
            displayId: Double,
            creditLineTotal: Double,
            itemDiscountTotal: Double,
            shippingDiscountTotal: Double,
            orderChange: JSON? = nil,
            regionId: String? = nil,
            customerId: String? = nil,
            salesChannelId: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            shippingAddress: Medusa.OrderAddress? = nil,
            billingAddress: Medusa.OrderAddress? = nil,
            items: [Medusa.OrderLineItem]? = nil,
            shippingMethods: [Medusa.OrderShippingMethod]? = nil,
            transactions: [Medusa.OrderTransaction]? = nil,
            summary: Medusa.Order.Summary? = nil,
            metadata: JSON? = nil,
            canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            creditLines: [Medusa.OrderCreditLine]? = nil,
            isDraftOrder: Bool? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customDisplayId: String? = nil,
            locale: String? = nil
        ) {
            self.id = id
            self.version = version
            self.status = status
            self.currencyCode = currencyCode
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.originalItemTotal = originalItemTotal
            self.originalItemSubtotal = originalItemSubtotal
            self.originalItemTaxTotal = originalItemTaxTotal
            self.itemTotal = itemTotal
            self.itemSubtotal = itemSubtotal
            self.itemTaxTotal = itemTaxTotal
            self.originalTotal = originalTotal
            self.originalSubtotal = originalSubtotal
            self.originalTaxTotal = originalTaxTotal
            self.total = total
            self.subtotal = subtotal
            self.taxTotal = taxTotal
            self.discountSubtotal = discountSubtotal
            self.discountTotal = discountTotal
            self.discountTaxTotal = discountTaxTotal
            self.giftCardTotal = giftCardTotal
            self.giftCardTaxTotal = giftCardTaxTotal
            self.shippingTotal = shippingTotal
            self.shippingSubtotal = shippingSubtotal
            self.shippingTaxTotal = shippingTaxTotal
            self.originalShippingTotal = originalShippingTotal
            self.originalShippingSubtotal = originalShippingSubtotal
            self.originalShippingTaxTotal = originalShippingTaxTotal
            self.displayId = displayId
            self.creditLineTotal = creditLineTotal
            self.itemDiscountTotal = itemDiscountTotal
            self.shippingDiscountTotal = shippingDiscountTotal
            self.orderChange = orderChange
            self.regionId = regionId
            self.customerId = customerId
            self.salesChannelId = salesChannelId
            self.email = email
            self.shippingAddress = shippingAddress
            self.billingAddress = billingAddress
            self.items = items
            self.shippingMethods = shippingMethods
            self.transactions = transactions
            self.summary = summary
            self.metadata = metadata
            self.canceledAt = canceledAt
            self.creditLines = creditLines
            self.isDraftOrder = isDraftOrder
            self.deletedAt = deletedAt
            self.customDisplayId = customDisplayId
            self.locale = locale
        }
    }
}

extension Medusa.Order.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "requires_action": .requiresAction
            case "pending": .pending
            case "completed": .completed
            case "draft": .draft
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .requiresAction: "requires_action"
        case .pending: "pending"
        case .completed: "completed"
        case .draft: "draft"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension Medusa.Order {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case requiresAction
        case pending
        case completed
        case draft
        case archived
        case other(String)
    }
}

extension Medusa.Order {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary: Hashable, Sendable, JSON.Coded {
        public var pendingDifference: Double
        public var currentOrderTotal: Double
        public var originalOrderTotal: Double
        public var transactionTotal: Double
        public var paidTotal: Double
        public var refundedTotal: Double
        public var creditLineTotal: Double
        public var accountingTotal: Double
        public var rawPendingDifference: JSON
        public var rawCurrentOrderTotal: JSON
        public var rawOriginalOrderTotal: JSON
        public var rawTransactionTotal: JSON
        public var rawPaidTotal: JSON
        public var rawRefundedTotal: JSON
        public var rawCreditLineTotal: JSON
        public var rawAccountingTotal: JSON

        public init(
            pendingDifference: Double,
            currentOrderTotal: Double,
            originalOrderTotal: Double,
            transactionTotal: Double,
            paidTotal: Double,
            refundedTotal: Double,
            creditLineTotal: Double,
            accountingTotal: Double,
            rawPendingDifference: JSON,
            rawCurrentOrderTotal: JSON,
            rawOriginalOrderTotal: JSON,
            rawTransactionTotal: JSON,
            rawPaidTotal: JSON,
            rawRefundedTotal: JSON,
            rawCreditLineTotal: JSON,
            rawAccountingTotal: JSON
        ) {
            self.pendingDifference = pendingDifference
            self.currentOrderTotal = currentOrderTotal
            self.originalOrderTotal = originalOrderTotal
            self.transactionTotal = transactionTotal
            self.paidTotal = paidTotal
            self.refundedTotal = refundedTotal
            self.creditLineTotal = creditLineTotal
            self.accountingTotal = accountingTotal
            self.rawPendingDifference = rawPendingDifference
            self.rawCurrentOrderTotal = rawCurrentOrderTotal
            self.rawOriginalOrderTotal = rawOriginalOrderTotal
            self.rawTransactionTotal = rawTransactionTotal
            self.rawPaidTotal = rawPaidTotal
            self.rawRefundedTotal = rawRefundedTotal
            self.rawCreditLineTotal = rawCreditLineTotal
            self.rawAccountingTotal = rawAccountingTotal
        }
    }
}
