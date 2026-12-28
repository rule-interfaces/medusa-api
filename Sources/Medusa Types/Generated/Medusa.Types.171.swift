public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BaseProductVariant: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var title: String
        public var sku: String
        public var barcode: String
        public var ean: String
        public var upc: String
        public var allowBackorder: Bool
        public var manageInventory: Bool
        public var hsCode: String
        public var originCountry: String
        public var midCode: String
        public var material: String
        public var weight: Double
        public var length: Double
        public var height: Double
        public var width: Double
        public var options: [Medusa.BaseProductOptionValue]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var thumbnail: String
        public var inventoryQuantity: Double?
        public var variantRank: Double?
        public var product: Medusa.BaseProduct?
        public var productId: String?
        public var calculatedPrice: Medusa.BaseCalculatedPriceSet?
        public var metadata: JSON?
        public var images: [Medusa.BaseProductImage]?

        @inline(never)
        public init(
            id: String,
            title: String,
            sku: String,
            barcode: String,
            ean: String,
            upc: String,
            allowBackorder: Bool,
            manageInventory: Bool,
            hsCode: String,
            originCountry: String,
            midCode: String,
            material: String,
            weight: Double,
            length: Double,
            height: Double,
            width: Double,
            options: [Medusa.BaseProductOptionValue],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            thumbnail: String,
            inventoryQuantity: Double? = nil,
            variantRank: Double? = nil,
            product: Medusa.BaseProduct? = nil,
            productId: String? = nil,
            calculatedPrice: Medusa.BaseCalculatedPriceSet? = nil,
            metadata: JSON? = nil,
            images: [Medusa.BaseProductImage]? = nil
        ) {
            self.id = id
            self.title = title
            self.sku = sku
            self.barcode = barcode
            self.ean = ean
            self.upc = upc
            self.allowBackorder = allowBackorder
            self.manageInventory = manageInventory
            self.hsCode = hsCode
            self.originCountry = originCountry
            self.midCode = midCode
            self.material = material
            self.weight = weight
            self.length = length
            self.height = height
            self.width = width
            self.options = options
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.thumbnail = thumbnail
            self.inventoryQuantity = inventoryQuantity
            self.variantRank = variantRank
            self.product = product
            self.productId = productId
            self.calculatedPrice = calculatedPrice
            self.metadata = metadata
            self.images = images
        }
    }
}
