public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreCartLineItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var title: String
        public var quantity: Double
        public var requiresShipping: Bool
        public var isDiscountable: Bool
        public var isTaxInclusive: Bool
        public var unitPrice: Double
        public var cart: JSON
        public var cartId: String
        public var subtitle: String?
        public var thumbnail: String?
        public var product: Medusa.StoreProduct?
        public var productId: String?
        public var productTitle: String?
        public var productDescription: String?
        public var productSubtitle: String?
        public var productType: String?
        public var productCollection: String?
        public var productHandle: String?
        public var variant: Medusa.StoreProductVariant?
        public var variantId: String?
        public var variantSku: String?
        public var variantBarcode: String?
        public var variantTitle: String?
        public var variantOptionValues: JSON?
        public var compareAtUnitPrice: Double?
        public var taxLines: [Medusa.BaseLineItemTaxLine]?
        public var adjustments: [Medusa.BaseLineItemAdjustment]?
        public var metadata: JSON?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var originalTotal: Double?
        public var originalSubtotal: Double?
        public var originalTaxTotal: Double?
        public var itemTotal: Double?
        public var itemSubtotal: Double?
        public var itemTaxTotal: Double?
        public var total: Double?
        public var subtotal: Double?
        public var taxTotal: Double?
        public var discountTotal: Double?
        public var discountTaxTotal: Double?

        @inline(never)
        public init(
            id: String,
            title: String,
            quantity: Double,
            requiresShipping: Bool,
            isDiscountable: Bool,
            isTaxInclusive: Bool,
            unitPrice: Double,
            cart: JSON,
            cartId: String,
            subtitle: String? = nil,
            thumbnail: String? = nil,
            product: Medusa.StoreProduct? = nil,
            productId: String? = nil,
            productTitle: String? = nil,
            productDescription: String? = nil,
            productSubtitle: String? = nil,
            productType: String? = nil,
            productCollection: String? = nil,
            productHandle: String? = nil,
            variant: Medusa.StoreProductVariant? = nil,
            variantId: String? = nil,
            variantSku: String? = nil,
            variantBarcode: String? = nil,
            variantTitle: String? = nil,
            variantOptionValues: JSON? = nil,
            compareAtUnitPrice: Double? = nil,
            taxLines: [Medusa.BaseLineItemTaxLine]? = nil,
            adjustments: [Medusa.BaseLineItemAdjustment]? = nil,
            metadata: JSON? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            originalTotal: Double? = nil,
            originalSubtotal: Double? = nil,
            originalTaxTotal: Double? = nil,
            itemTotal: Double? = nil,
            itemSubtotal: Double? = nil,
            itemTaxTotal: Double? = nil,
            total: Double? = nil,
            subtotal: Double? = nil,
            taxTotal: Double? = nil,
            discountTotal: Double? = nil,
            discountTaxTotal: Double? = nil
        ) {
            self.id = id
            self.title = title
            self.quantity = quantity
            self.requiresShipping = requiresShipping
            self.isDiscountable = isDiscountable
            self.isTaxInclusive = isTaxInclusive
            self.unitPrice = unitPrice
            self.cart = cart
            self.cartId = cartId
            self.subtitle = subtitle
            self.thumbnail = thumbnail
            self.product = product
            self.productId = productId
            self.productTitle = productTitle
            self.productDescription = productDescription
            self.productSubtitle = productSubtitle
            self.productType = productType
            self.productCollection = productCollection
            self.productHandle = productHandle
            self.variant = variant
            self.variantId = variantId
            self.variantSku = variantSku
            self.variantBarcode = variantBarcode
            self.variantTitle = variantTitle
            self.variantOptionValues = variantOptionValues
            self.compareAtUnitPrice = compareAtUnitPrice
            self.taxLines = taxLines
            self.adjustments = adjustments
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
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
        }
    }
}
