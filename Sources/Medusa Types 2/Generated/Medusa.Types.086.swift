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
    public struct StoreCart: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var currencyCode: String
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
        public var promotions: [Medusa.StoreCartPromotion]
        public var region: Medusa.StoreRegion?
        public var regionId: String?
        public var customerId: String?
        public var salesChannelId: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var shippingAddress: Medusa.StoreCartAddress?
        public var billingAddress: Medusa.StoreCartAddress?
        public var items: [Medusa.StoreCartLineItem]?
        public var shippingMethods: [Medusa.StoreCartShippingMethod]?
        public var paymentCollection: Medusa.StorePaymentCollection?
        public var metadata: JSON?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            id: String,
            currencyCode: String,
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
            promotions: [Medusa.StoreCartPromotion],
            region: Medusa.StoreRegion? = nil,
            regionId: String? = nil,
            customerId: String? = nil,
            salesChannelId: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            shippingAddress: Medusa.StoreCartAddress? = nil,
            billingAddress: Medusa.StoreCartAddress? = nil,
            items: [Medusa.StoreCartLineItem]? = nil,
            shippingMethods: [Medusa.StoreCartShippingMethod]? = nil,
            paymentCollection: Medusa.StorePaymentCollection? = nil,
            metadata: JSON? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.currencyCode = currencyCode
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
            self.promotions = promotions
            self.region = region
            self.regionId = regionId
            self.customerId = customerId
            self.salesChannelId = salesChannelId
            self.email = email
            self.shippingAddress = shippingAddress
            self.billingAddress = billingAddress
            self.items = items
            self.shippingMethods = shippingMethods
            self.paymentCollection = paymentCollection
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.completedAt = completedAt
        }
    }
}
