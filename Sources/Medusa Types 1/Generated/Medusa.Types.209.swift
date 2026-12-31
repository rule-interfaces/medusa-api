public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreOrderShippingMethod: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var orderId: String
        public var name: String
        public var amount: Double
        public var isTaxInclusive: Bool
        public var shippingOptionId: String
        public var data: JSON
        public var metadata: JSON
        public var originalTotal: Double
        public var originalSubtotal: Double
        public var originalTaxTotal: Double
        public var total: Double
        public var subtotal: Double
        public var taxTotal: Double
        public var discountTotal: Double
        public var discountTaxTotal: Double
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var taxLines: [Medusa.StoreOrderShippingMethod.TaxLines]?
        public var adjustments: [Medusa.StoreOrderShippingMethod.Adjustments]?
        public var detail: Medusa.StoreOrderShippingMethod.Detail?
        public var description: String?

        public init(
            id: String,
            orderId: String,
            name: String,
            amount: Double,
            isTaxInclusive: Bool,
            shippingOptionId: String,
            data: JSON,
            metadata: JSON,
            originalTotal: Double,
            originalSubtotal: Double,
            originalTaxTotal: Double,
            total: Double,
            subtotal: Double,
            taxTotal: Double,
            discountTotal: Double,
            discountTaxTotal: Double,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            taxLines: [Medusa.StoreOrderShippingMethod.TaxLines]? = nil,
            adjustments: [Medusa.StoreOrderShippingMethod.Adjustments]? = nil,
            detail: Medusa.StoreOrderShippingMethod.Detail? = nil,
            description: String? = nil
        ) {
            self.id = id
            self.orderId = orderId
            self.name = name
            self.amount = amount
            self.isTaxInclusive = isTaxInclusive
            self.shippingOptionId = shippingOptionId
            self.data = data
            self.metadata = metadata
            self.originalTotal = originalTotal
            self.originalSubtotal = originalSubtotal
            self.originalTaxTotal = originalTaxTotal
            self.total = total
            self.subtotal = subtotal
            self.taxTotal = taxTotal
            self.discountTotal = discountTotal
            self.discountTaxTotal = discountTaxTotal
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.taxLines = taxLines
            self.adjustments = adjustments
            self.detail = detail
            self.description = description
        }
    }
}

extension Medusa.StoreOrderShippingMethod {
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

extension Medusa.StoreOrderShippingMethod {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Adjustments: Hashable, Sendable, JSON.Coded {
        public var shippingMethod: JSON
        public var shippingMethodId: String
        public var id: String
        public var amount: Double
        public var orderId: String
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
            orderId: String,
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
            self.orderId = orderId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.code = code
            self.description = description
            self.promotionId = promotionId
            self.providerId = providerId
        }
    }
}

extension Medusa.StoreOrderShippingMethod {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Detail: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var shippingMethodId: String
        public var shippingMethod: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var claimId: String?
        public var exchangeId: String?
        public var returnId: String?

        public init(
            id: String,
            shippingMethodId: String,
            shippingMethod: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            claimId: String? = nil,
            exchangeId: String? = nil,
            returnId: String? = nil
        ) {
            self.id = id
            self.shippingMethodId = shippingMethodId
            self.shippingMethod = shippingMethod
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.claimId = claimId
            self.exchangeId = exchangeId
            self.returnId = returnId
        }
    }
}
