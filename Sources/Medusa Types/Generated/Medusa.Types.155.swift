public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminOrderLinePreview: Hashable, Sendable, JSON.Coded {
        public var returnRequestedTotal: Double
        public var title: String
        public var id: String
        public var metadata: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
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
        public var subtitle: String
        public var thumbnail: String
        public var variantId: String
        public var productId: String
        public var productTitle: String
        public var productDescription: String
        public var productSubtitle: String
        public var productTypeId: String
        public var productType: String
        public var productCollection: String
        public var productHandle: String
        public var variantSku: String
        public var variantBarcode: String
        public var variantTitle: String
        public var variantOptionValues: JSON
        public var requiresShipping: Bool
        public var isDiscountable: Bool
        public var isTaxInclusive: Bool
        public var unitPrice: Double
        public var quantity: Double
        public var detail: Medusa.BaseOrderItemDetail
        public var refundableTotal: Double
        public var refundableTotalPerUnit: Double
        public var actions: [Medusa.AdminOrderChangeAction]?
        public var variant: Medusa.AdminProductVariant?
        public var product: Medusa.AdminProduct?
        public var compareAtUnitPrice: Double?
        public var taxLines: [Medusa.BaseOrderLineItemTaxLine]?
        public var adjustments: [Medusa.BaseOrderLineItemAdjustment]?

        @inline(never)
        public init(
            returnRequestedTotal: Double,
            title: String,
            id: String,
            metadata: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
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
            subtitle: String,
            thumbnail: String,
            variantId: String,
            productId: String,
            productTitle: String,
            productDescription: String,
            productSubtitle: String,
            productTypeId: String,
            productType: String,
            productCollection: String,
            productHandle: String,
            variantSku: String,
            variantBarcode: String,
            variantTitle: String,
            variantOptionValues: JSON,
            requiresShipping: Bool,
            isDiscountable: Bool,
            isTaxInclusive: Bool,
            unitPrice: Double,
            quantity: Double,
            detail: Medusa.BaseOrderItemDetail,
            refundableTotal: Double,
            refundableTotalPerUnit: Double,
            actions: [Medusa.AdminOrderChangeAction]? = nil,
            variant: Medusa.AdminProductVariant? = nil,
            product: Medusa.AdminProduct? = nil,
            compareAtUnitPrice: Double? = nil,
            taxLines: [Medusa.BaseOrderLineItemTaxLine]? = nil,
            adjustments: [Medusa.BaseOrderLineItemAdjustment]? = nil
        ) {
            self.returnRequestedTotal = returnRequestedTotal
            self.title = title
            self.id = id
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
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
            self.subtitle = subtitle
            self.thumbnail = thumbnail
            self.variantId = variantId
            self.productId = productId
            self.productTitle = productTitle
            self.productDescription = productDescription
            self.productSubtitle = productSubtitle
            self.productTypeId = productTypeId
            self.productType = productType
            self.productCollection = productCollection
            self.productHandle = productHandle
            self.variantSku = variantSku
            self.variantBarcode = variantBarcode
            self.variantTitle = variantTitle
            self.variantOptionValues = variantOptionValues
            self.requiresShipping = requiresShipping
            self.isDiscountable = isDiscountable
            self.isTaxInclusive = isTaxInclusive
            self.unitPrice = unitPrice
            self.quantity = quantity
            self.detail = detail
            self.refundableTotal = refundableTotal
            self.refundableTotalPerUnit = refundableTotalPerUnit
            self.actions = actions
            self.variant = variant
            self.product = product
            self.compareAtUnitPrice = compareAtUnitPrice
            self.taxLines = taxLines
            self.adjustments = adjustments
        }
    }
}
