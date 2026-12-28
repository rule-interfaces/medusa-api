public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreProductVariant: Hashable, Sendable, JSON.Coded {
        public var options: [Medusa.StoreProductOptionValue]
        public var length: Double
        public var title: String
        public var id: String
        public var width: Double
        public var weight: Double
        public var height: Double
        public var originCountry: String
        public var hsCode: String
        public var midCode: String
        public var material: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var sku: String
        public var barcode: String
        public var ean: String
        public var upc: String
        public var allowBackorder: Bool
        public var manageInventory: Bool
        public var thumbnail: String
        public var product: JSON?
        public var metadata: JSON?
        public var productId: String?
        public var inventoryQuantity: Double?
        public var variantRank: Double?
        public var calculatedPrice: Medusa.BaseCalculatedPriceSet?
        public var images: [Medusa.BaseProductImage]?

        public init(
            options: [Medusa.StoreProductOptionValue],
            length: Double,
            title: String,
            id: String,
            width: Double,
            weight: Double,
            height: Double,
            originCountry: String,
            hsCode: String,
            midCode: String,
            material: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            sku: String,
            barcode: String,
            ean: String,
            upc: String,
            allowBackorder: Bool,
            manageInventory: Bool,
            thumbnail: String,
            product: JSON? = nil,
            metadata: JSON? = nil,
            productId: String? = nil,
            inventoryQuantity: Double? = nil,
            variantRank: Double? = nil,
            calculatedPrice: Medusa.BaseCalculatedPriceSet? = nil,
            images: [Medusa.BaseProductImage]? = nil
        ) {
            self.options = options
            self.length = length
            self.title = title
            self.id = id
            self.width = width
            self.weight = weight
            self.height = height
            self.originCountry = originCountry
            self.hsCode = hsCode
            self.midCode = midCode
            self.material = material
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.sku = sku
            self.barcode = barcode
            self.ean = ean
            self.upc = upc
            self.allowBackorder = allowBackorder
            self.manageInventory = manageInventory
            self.thumbnail = thumbnail
            self.product = product
            self.metadata = metadata
            self.productId = productId
            self.inventoryQuantity = inventoryQuantity
            self.variantRank = variantRank
            self.calculatedPrice = calculatedPrice
            self.images = images
        }
    }
}
