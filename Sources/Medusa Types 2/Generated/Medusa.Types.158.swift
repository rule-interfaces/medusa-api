public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderLineItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var title: String
        public var requiresShipping: Bool
        public var isDiscountable: Bool
        public var isTaxInclusive: Bool
        public var unitPrice: Double
        public var quantity: Double
        public var detail: Medusa.OrderItem
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var originalTotal: Double
        public var originalSubtotal: Double
        public var originalTaxTotal: Double
        public var itemTotal: Double
        public var itemSubtotal: Double
        public var itemTaxTotal: Double
        public var total: Double
        public var subtotal: Double
        public var taxTotal: Double
        public var discountTotal: Double
        public var discountTaxTotal: Double
        public var refundableTotal: Double
        public var refundableTotalPerUnit: Double
        public var isGiftcard: Bool
        public var isCustomPrice: Bool
        public var subtitle: String?
        public var thumbnail: String?
        public var variantId: String?
        public var productId: String?
        public var productTitle: String?
        public var productDescription: String?
        public var productSubtitle: String?
        public var productType: String?
        public var productCollection: String?
        public var productHandle: String?
        public var variantSku: String?
        public var variantBarcode: String?
        public var variantTitle: String?
        public var variantOptionValues: JSON?
        public var compareAtUnitPrice: Double?
        public var taxLines: [Medusa.OrderLineItemTaxLine]?
        public var adjustments: [Medusa.OrderLineItemAdjustment]?
        public var metadata: JSON?
        public var productTypeId: String?
        public var lineItemMetadata: JSON?

        @inline(never)
        public init(
            id: String,
            title: String,
            requiresShipping: Bool,
            isDiscountable: Bool,
            isTaxInclusive: Bool,
            unitPrice: Double,
            quantity: Double,
            detail: Medusa.OrderItem,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            originalTotal: Double,
            originalSubtotal: Double,
            originalTaxTotal: Double,
            itemTotal: Double,
            itemSubtotal: Double,
            itemTaxTotal: Double,
            total: Double,
            subtotal: Double,
            taxTotal: Double,
            discountTotal: Double,
            discountTaxTotal: Double,
            refundableTotal: Double,
            refundableTotalPerUnit: Double,
            isGiftcard: Bool,
            isCustomPrice: Bool,
            subtitle: String? = nil,
            thumbnail: String? = nil,
            variantId: String? = nil,
            productId: String? = nil,
            productTitle: String? = nil,
            productDescription: String? = nil,
            productSubtitle: String? = nil,
            productType: String? = nil,
            productCollection: String? = nil,
            productHandle: String? = nil,
            variantSku: String? = nil,
            variantBarcode: String? = nil,
            variantTitle: String? = nil,
            variantOptionValues: JSON? = nil,
            compareAtUnitPrice: Double? = nil,
            taxLines: [Medusa.OrderLineItemTaxLine]? = nil,
            adjustments: [Medusa.OrderLineItemAdjustment]? = nil,
            metadata: JSON? = nil,
            productTypeId: String? = nil,
            lineItemMetadata: JSON? = nil
        ) {
            self.id = id
            self.title = title
            self.requiresShipping = requiresShipping
            self.isDiscountable = isDiscountable
            self.isTaxInclusive = isTaxInclusive
            self.unitPrice = unitPrice
            self.quantity = quantity
            self.detail = detail
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.originalTotal = originalTotal
            self.originalSubtotal = originalSubtotal
            self.originalTaxTotal = originalTaxTotal
            self.itemTotal = itemTotal
            self.itemSubtotal = itemSubtotal
            self.itemTaxTotal = itemTaxTotal
            self.total = total
            self.subtotal = subtotal
            self.taxTotal = taxTotal
            self.discountTotal = discountTotal
            self.discountTaxTotal = discountTaxTotal
            self.refundableTotal = refundableTotal
            self.refundableTotalPerUnit = refundableTotalPerUnit
            self.isGiftcard = isGiftcard
            self.isCustomPrice = isCustomPrice
            self.subtitle = subtitle
            self.thumbnail = thumbnail
            self.variantId = variantId
            self.productId = productId
            self.productTitle = productTitle
            self.productDescription = productDescription
            self.productSubtitle = productSubtitle
            self.productType = productType
            self.productCollection = productCollection
            self.productHandle = productHandle
            self.variantSku = variantSku
            self.variantBarcode = variantBarcode
            self.variantTitle = variantTitle
            self.variantOptionValues = variantOptionValues
            self.compareAtUnitPrice = compareAtUnitPrice
            self.taxLines = taxLines
            self.adjustments = adjustments
            self.metadata = metadata
            self.productTypeId = productTypeId
            self.lineItemMetadata = lineItemMetadata
        }
    }
}
