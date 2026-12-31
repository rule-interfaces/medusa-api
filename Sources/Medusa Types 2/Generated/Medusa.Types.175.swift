public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BaseCartShippingMethod: Hashable, Sendable, JSON.Coded {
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
        public var taxLines: [Medusa.BaseShippingMethodTaxLine]?
        public var adjustments: [Medusa.BaseShippingMethodAdjustment]?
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
            taxLines: [Medusa.BaseShippingMethodTaxLine]? = nil,
            adjustments: [Medusa.BaseShippingMethodAdjustment]? = nil,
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
