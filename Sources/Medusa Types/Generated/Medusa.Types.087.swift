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
    public struct StoreOrder: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var regionId: String
        public var customerId: String
        public var salesChannelId: String
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var currencyCode: String
        public var items: [Medusa.StoreOrderLineItem]
        public var shippingMethods: [Medusa.StoreOrderShippingMethod]
        public var paymentStatus: Medusa.StoreOrder.PaymentStatus
        public var fulfillmentStatus: Medusa.StoreOrder.FulfillmentStatus
        public var summary: Medusa.BaseOrderSummary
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
        public var status: String
        public var creditLineTotal: Double
        public var itemDiscountTotal: Double
        public var shippingDiscountTotal: Double
        public var displayId: Double?
        public var shippingAddress: Medusa.StoreOrderAddress?
        public var billingAddress: Medusa.StoreOrderAddress?
        public var paymentCollections: [Medusa.StorePaymentCollection]?
        public var fulfillments: [Medusa.StoreOrderFulfillment]?
        public var metadata: JSON?
        public var customer: Medusa.StoreCustomer?
        public var transactions: [Medusa.BaseOrderTransaction]?
        public var customDisplayId: String?

        @inline(never)
        public init(
            id: String,
            regionId: String,
            customerId: String,
            salesChannelId: String,
            email: Coder::Coder.Text<Email::Email.Address>,
            currencyCode: String,
            items: [Medusa.StoreOrderLineItem],
            shippingMethods: [Medusa.StoreOrderShippingMethod],
            paymentStatus: Medusa.StoreOrder.PaymentStatus,
            fulfillmentStatus: Medusa.StoreOrder.FulfillmentStatus,
            summary: Medusa.BaseOrderSummary,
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
            status: String,
            creditLineTotal: Double,
            itemDiscountTotal: Double,
            shippingDiscountTotal: Double,
            displayId: Double? = nil,
            shippingAddress: Medusa.StoreOrderAddress? = nil,
            billingAddress: Medusa.StoreOrderAddress? = nil,
            paymentCollections: [Medusa.StorePaymentCollection]? = nil,
            fulfillments: [Medusa.StoreOrderFulfillment]? = nil,
            metadata: JSON? = nil,
            customer: Medusa.StoreCustomer? = nil,
            transactions: [Medusa.BaseOrderTransaction]? = nil,
            customDisplayId: String? = nil
        ) {
            self.id = id
            self.regionId = regionId
            self.customerId = customerId
            self.salesChannelId = salesChannelId
            self.email = email
            self.currencyCode = currencyCode
            self.items = items
            self.shippingMethods = shippingMethods
            self.paymentStatus = paymentStatus
            self.fulfillmentStatus = fulfillmentStatus
            self.summary = summary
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
            self.status = status
            self.creditLineTotal = creditLineTotal
            self.itemDiscountTotal = itemDiscountTotal
            self.shippingDiscountTotal = shippingDiscountTotal
            self.displayId = displayId
            self.shippingAddress = shippingAddress
            self.billingAddress = billingAddress
            self.paymentCollections = paymentCollections
            self.fulfillments = fulfillments
            self.metadata = metadata
            self.customer = customer
            self.transactions = transactions
            self.customDisplayId = customDisplayId
        }
    }
}

extension Medusa.StoreOrder.PaymentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "not_paid": .notPaid
            case "awaiting": .awaiting
            case "authorized": .authorized
            case "partially_authorized": .partiallyAuthorized
            case "captured": .captured
            case "partially_captured": .partiallyCaptured
            case "partially_refunded": .partiallyRefunded
            case "refunded": .refunded
            case "requires_action": .requiresAction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .notPaid: "not_paid"
        case .awaiting: "awaiting"
        case .authorized: "authorized"
        case .partiallyAuthorized: "partially_authorized"
        case .captured: "captured"
        case .partiallyCaptured: "partially_captured"
        case .partiallyRefunded: "partially_refunded"
        case .refunded: "refunded"
        case .requiresAction: "requires_action"
        case .other(let value): value
        }
    }
}

extension Medusa.StoreOrder.FulfillmentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "not_fulfilled": .notFulfilled
            case "partially_fulfilled": .partiallyFulfilled
            case "fulfilled": .fulfilled
            case "partially_shipped": .partiallyShipped
            case "shipped": .shipped
            case "partially_delivered": .partiallyDelivered
            case "delivered": .delivered
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .notFulfilled: "not_fulfilled"
        case .partiallyFulfilled: "partially_fulfilled"
        case .fulfilled: "fulfilled"
        case .partiallyShipped: "partially_shipped"
        case .shipped: "shipped"
        case .partiallyDelivered: "partially_delivered"
        case .delivered: "delivered"
        case .other(let value): value
        }
    }
}

extension Medusa.StoreOrder {
    public enum PaymentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case notPaid
        case awaiting
        case authorized
        case partiallyAuthorized
        case captured
        case partiallyCaptured
        case partiallyRefunded
        case refunded
        case requiresAction
        case other(String)
    }
}

extension Medusa.StoreOrder {
    public enum FulfillmentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case notFulfilled
        case partiallyFulfilled
        case fulfilled
        case partiallyShipped
        case shipped
        case partiallyDelivered
        case delivered
        case other(String)
    }
}
