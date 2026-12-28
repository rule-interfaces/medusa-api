public import JSON
public import JSON_Macros

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminInventoryItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var requiresShipping: Bool
        public var stockedQuantity: Double
        public var reservedQuantity: Double
        public var sku: String?
        public var originCountry: String?
        public var hsCode: String?
        public var midCode: String?
        public var material: String?
        public var weight: Double?
        public var length: Double?
        public var height: Double?
        public var width: Double?
        public var title: String?
        public var description: String?
        public var thumbnail: String?
        public var metadata: JSON?
        public var locationLevels: [Medusa.AdminInventoryLevel]?
        public var unitOfMeasure: String?

        public init(
            id: String,
            requiresShipping: Bool,
            stockedQuantity: Double,
            reservedQuantity: Double,
            sku: String? = nil,
            originCountry: String? = nil,
            hsCode: String? = nil,
            midCode: String? = nil,
            material: String? = nil,
            weight: Double? = nil,
            length: Double? = nil,
            height: Double? = nil,
            width: Double? = nil,
            title: String? = nil,
            description: String? = nil,
            thumbnail: String? = nil,
            metadata: JSON? = nil,
            locationLevels: [Medusa.AdminInventoryLevel]? = nil,
            unitOfMeasure: String? = nil
        ) {
            self.id = id
            self.requiresShipping = requiresShipping
            self.stockedQuantity = stockedQuantity
            self.reservedQuantity = reservedQuantity
            self.sku = sku
            self.originCountry = originCountry
            self.hsCode = hsCode
            self.midCode = midCode
            self.material = material
            self.weight = weight
            self.length = length
            self.height = height
            self.width = width
            self.title = title
            self.description = description
            self.thumbnail = thumbnail
            self.metadata = metadata
            self.locationLevels = locationLevels
            self.unitOfMeasure = unitOfMeasure
        }
    }
}
