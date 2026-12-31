public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreOrderLineItem: Hashable, Sendable, JSON.Coded {
        public var detail: Medusa.StoreOrderLineItem.Detail
        public var title: String
        public var id: String
        public var metadata: JSON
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
        public var subtitle: String
        public var thumbnail: String
        public var variantId: String
        public var productId: String
        public var productTitle: String
        public var productDescription: String
        public var productSubtitle: String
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
        public var productTypeId: String
        public var variant: Medusa.StoreProductVariant?
        public var product: Medusa.StoreProduct?
        public var taxLines: [Medusa.StoreOrderLineItem.TaxLines]?
        public var adjustments: [Medusa.StoreOrderLineItem.Adjustments]?
        public var compareAtUnitPrice: Double?

        @inline(never)
        public init(
            detail: Medusa.StoreOrderLineItem.Detail,
            title: String,
            id: String,
            metadata: JSON,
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
            subtitle: String,
            thumbnail: String,
            variantId: String,
            productId: String,
            productTitle: String,
            productDescription: String,
            productSubtitle: String,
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
            productTypeId: String,
            variant: Medusa.StoreProductVariant? = nil,
            product: Medusa.StoreProduct? = nil,
            taxLines: [Medusa.StoreOrderLineItem.TaxLines]? = nil,
            adjustments: [Medusa.StoreOrderLineItem.Adjustments]? = nil,
            compareAtUnitPrice: Double? = nil
        ) {
            self.detail = detail
            self.title = title
            self.id = id
            self.metadata = metadata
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
            self.requiresShipping = requiresShipping
            self.isDiscountable = isDiscountable
            self.isTaxInclusive = isTaxInclusive
            self.unitPrice = unitPrice
            self.quantity = quantity
            self.productTypeId = productTypeId
            self.variant = variant
            self.product = product
            self.taxLines = taxLines
            self.adjustments = adjustments
            self.compareAtUnitPrice = compareAtUnitPrice
        }
    }
}

extension Medusa.StoreOrderLineItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxLines: Hashable, Sendable, JSON.Coded {
        public var item: JSON
        public var itemId: String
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
            item: JSON,
            itemId: String,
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
            self.item = item
            self.itemId = itemId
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

extension Medusa.StoreOrderLineItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Adjustments: Hashable, Sendable, JSON.Coded {
        public var item: JSON
        public var itemId: String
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
            item: JSON,
            itemId: String,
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
            self.item = item
            self.itemId = itemId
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

extension Medusa.StoreOrderLineItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Detail: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var itemId: String
        public var item: JSON
        public var quantity: Double
        public var fulfilledQuantity: Double
        public var deliveredQuantity: Double
        public var shippedQuantity: Double
        public var returnRequestedQuantity: Double
        public var returnReceivedQuantity: Double
        public var returnDismissedQuantity: Double
        public var writtenOffQuantity: Double
        public var metadata: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: String,
            itemId: String,
            item: JSON,
            quantity: Double,
            fulfilledQuantity: Double,
            deliveredQuantity: Double,
            shippedQuantity: Double,
            returnRequestedQuantity: Double,
            returnReceivedQuantity: Double,
            returnDismissedQuantity: Double,
            writtenOffQuantity: Double,
            metadata: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.itemId = itemId
            self.item = item
            self.quantity = quantity
            self.fulfilledQuantity = fulfilledQuantity
            self.deliveredQuantity = deliveredQuantity
            self.shippedQuantity = shippedQuantity
            self.returnRequestedQuantity = returnRequestedQuantity
            self.returnReceivedQuantity = returnReceivedQuantity
            self.returnDismissedQuantity = returnDismissedQuantity
            self.writtenOffQuantity = writtenOffQuantity
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
