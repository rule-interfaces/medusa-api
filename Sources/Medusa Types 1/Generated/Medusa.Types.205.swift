public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreCartShippingMethod: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var cartId: String
        public var name: String
        public var amount: Double
        public var isTaxInclusive: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var shippingOptionId: String?
        public var data: JSON?
        public var metadata: JSON?
        public var taxLines: [Medusa.StoreCartShippingMethod.TaxLines]?
        public var adjustments: [Medusa.StoreCartShippingMethod.Adjustments]?
        public var originalTotal: Double?
        public var originalSubtotal: Double?
        public var originalTaxTotal: Double?
        public var total: Double?
        public var subtotal: Double?
        public var taxTotal: Double?
        public var discountTotal: Double?
        public var discountTaxTotal: Double?

        public init(
            id: String,
            cartId: String,
            name: String,
            amount: Double,
            isTaxInclusive: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            shippingOptionId: String? = nil,
            data: JSON? = nil,
            metadata: JSON? = nil,
            taxLines: [Medusa.StoreCartShippingMethod.TaxLines]? = nil,
            adjustments: [Medusa.StoreCartShippingMethod.Adjustments]? = nil,
            originalTotal: Double? = nil,
            originalSubtotal: Double? = nil,
            originalTaxTotal: Double? = nil,
            total: Double? = nil,
            subtotal: Double? = nil,
            taxTotal: Double? = nil,
            discountTotal: Double? = nil,
            discountTaxTotal: Double? = nil
        ) {
            self.id = id
            self.cartId = cartId
            self.name = name
            self.amount = amount
            self.isTaxInclusive = isTaxInclusive
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.shippingOptionId = shippingOptionId
            self.data = data
            self.metadata = metadata
            self.taxLines = taxLines
            self.adjustments = adjustments
            self.originalTotal = originalTotal
            self.originalSubtotal = originalSubtotal
            self.originalTaxTotal = originalTaxTotal
            self.total = total
            self.subtotal = subtotal
            self.taxTotal = taxTotal
            self.discountTotal = discountTotal
            self.discountTaxTotal = discountTaxTotal
        }
    }
}

extension Medusa.StoreCartShippingMethod {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxLines: Hashable, Sendable, JSON.Coded {
        public var shippingMethod: JSON
        public var shippingMethodId: String
        public var total: Double
        public var subtotal: Double
        public var id: String
        public var code: String
        public var rate: Double
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var taxRateId: String?
        public var providerId: String?

        public init(
            shippingMethod: JSON,
            shippingMethodId: String,
            total: Double,
            subtotal: Double,
            id: String,
            code: String,
            rate: Double,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            taxRateId: String? = nil,
            providerId: String? = nil
        ) {
            self.shippingMethod = shippingMethod
            self.shippingMethodId = shippingMethodId
            self.total = total
            self.subtotal = subtotal
            self.id = id
            self.code = code
            self.rate = rate
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.taxRateId = taxRateId
            self.providerId = providerId
        }
    }
}

extension Medusa.StoreCartShippingMethod {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Adjustments: Hashable, Sendable, JSON.Coded {
        public var shippingMethod: JSON
        public var shippingMethodId: String
        public var id: String
        public var amount: Double
        public var cartId: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var code: String?
        public var description: String?
        public var promotionId: String?
        public var providerId: String?

        public init(
            shippingMethod: JSON,
            shippingMethodId: String,
            id: String,
            amount: Double,
            cartId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            code: String? = nil,
            description: String? = nil,
            promotionId: String? = nil,
            providerId: String? = nil
        ) {
            self.shippingMethod = shippingMethod
            self.shippingMethodId = shippingMethodId
            self.id = id
            self.amount = amount
            self.cartId = cartId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.code = code
            self.description = description
            self.promotionId = promotionId
            self.providerId = providerId
        }
    }
}
