public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreProduct: Hashable, Sendable, JSON.Coded {
        public var length: Double
        public var title: String
        public var status: Medusa.StoreProduct.Status
        public var options: [Medusa.StoreProductOption]
        public var description: String
        public var id: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var variants: [Medusa.StoreProductVariant]
        public var handle: String
        public var subtitle: String
        public var isGiftcard: Bool
        public var thumbnail: String
        public var width: Double
        public var weight: Double
        public var height: Double
        public var originCountry: String
        public var hsCode: String
        public var midCode: String
        public var material: String
        public var collectionId: String
        public var typeId: String
        public var images: [Medusa.StoreProductImage]
        public var discountable: Bool
        public var externalId: String
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var categories: [JSON]?
        public var type: Medusa.StoreProductType?
        public var metadata: JSON?
        public var collection: Medusa.StoreCollection?
        public var tags: [Medusa.StoreProductTag]?

        @inline(never)
        public init(
            length: Double,
            title: String,
            status: Medusa.StoreProduct.Status,
            options: [Medusa.StoreProductOption],
            description: String,
            id: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            variants: [Medusa.StoreProductVariant],
            handle: String,
            subtitle: String,
            isGiftcard: Bool,
            thumbnail: String,
            width: Double,
            weight: Double,
            height: Double,
            originCountry: String,
            hsCode: String,
            midCode: String,
            material: String,
            collectionId: String,
            typeId: String,
            images: [Medusa.StoreProductImage],
            discountable: Bool,
            externalId: String,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            categories: [JSON]? = nil,
            type: Medusa.StoreProductType? = nil,
            metadata: JSON? = nil,
            collection: Medusa.StoreCollection? = nil,
            tags: [Medusa.StoreProductTag]? = nil
        ) {
            self.length = length
            self.title = title
            self.status = status
            self.options = options
            self.description = description
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.variants = variants
            self.handle = handle
            self.subtitle = subtitle
            self.isGiftcard = isGiftcard
            self.thumbnail = thumbnail
            self.width = width
            self.weight = weight
            self.height = height
            self.originCountry = originCountry
            self.hsCode = hsCode
            self.midCode = midCode
            self.material = material
            self.collectionId = collectionId
            self.typeId = typeId
            self.images = images
            self.discountable = discountable
            self.externalId = externalId
            self.deletedAt = deletedAt
            self.categories = categories
            self.type = type
            self.metadata = metadata
            self.collection = collection
            self.tags = tags
        }
    }
}

extension Medusa.StoreProduct.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "proposed": .proposed
            case "published": .published
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .proposed: "proposed"
        case .published: "published"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Medusa.StoreProduct {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case proposed
        case published
        case rejected
        case other(String)
    }
}
