public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminBatchUpdateProductVariant: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var title: String?
        public var sku: String?
        public var ean: String?
        public var upc: String?
        public var barcode: String?
        public var hsCode: String?
        public var midCode: String?
        public var allowBackorder: Bool?
        public var manageInventory: Bool?
        public var variantRank: Double?
        public var weight: Double?
        public var length: Double?
        public var height: Double?
        public var width: Double?
        public var originCountry: String?
        public var material: String?
        public var metadata: JSON?
        public var prices: [Medusa.AdminUpdateProductVariantPrice]?
        public var options: JSON?
        public var thumbnail: String?

        public init(
            id: String,
            title: String? = nil,
            sku: String? = nil,
            ean: String? = nil,
            upc: String? = nil,
            barcode: String? = nil,
            hsCode: String? = nil,
            midCode: String? = nil,
            allowBackorder: Bool? = nil,
            manageInventory: Bool? = nil,
            variantRank: Double? = nil,
            weight: Double? = nil,
            length: Double? = nil,
            height: Double? = nil,
            width: Double? = nil,
            originCountry: String? = nil,
            material: String? = nil,
            metadata: JSON? = nil,
            prices: [Medusa.AdminUpdateProductVariantPrice]? = nil,
            options: JSON? = nil,
            thumbnail: String? = nil
        ) {
            self.id = id
            self.title = title
            self.sku = sku
            self.ean = ean
            self.upc = upc
            self.barcode = barcode
            self.hsCode = hsCode
            self.midCode = midCode
            self.allowBackorder = allowBackorder
            self.manageInventory = manageInventory
            self.variantRank = variantRank
            self.weight = weight
            self.length = length
            self.height = height
            self.width = width
            self.originCountry = originCountry
            self.material = material
            self.metadata = metadata
            self.prices = prices
            self.options = options
            self.thumbnail = thumbnail
        }
    }
}
