public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminProduct: Hashable, Sendable, JSON.Coded {
        public var variants: [Medusa.AdminProductVariant]
        public var type: Medusa.AdminProductType
        public var length: Double
        public var title: String
        public var status: Medusa.AdminProduct.Status
        public var options: [Medusa.AdminProductOption]
        public var description: String
        public var id: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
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
        public var images: [Medusa.AdminProductImage]
        public var discountable: Bool
        public var externalId: String
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var collection: Medusa.AdminCollection?
        public var categories: [Medusa.AdminProductCategory]?
        public var salesChannels: [Medusa.AdminSalesChannel]?
        public var tags: [Medusa.AdminProductTag]?
        public var metadata: JSON?
        public var shippingProfile: Medusa.AdminShippingProfile?
        public var translations: [Medusa.AdminTranslation]?

        @inline(never)
        public init(
            variants: [Medusa.AdminProductVariant],
            type: Medusa.AdminProductType,
            length: Double,
            title: String,
            status: Medusa.AdminProduct.Status,
            options: [Medusa.AdminProductOption],
            description: String,
            id: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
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
            images: [Medusa.AdminProductImage],
            discountable: Bool,
            externalId: String,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            collection: Medusa.AdminCollection? = nil,
            categories: [Medusa.AdminProductCategory]? = nil,
            salesChannels: [Medusa.AdminSalesChannel]? = nil,
            tags: [Medusa.AdminProductTag]? = nil,
            metadata: JSON? = nil,
            shippingProfile: Medusa.AdminShippingProfile? = nil,
            translations: [Medusa.AdminTranslation]? = nil
        ) {
            self.variants = variants
            self.type = type
            self.length = length
            self.title = title
            self.status = status
            self.options = options
            self.description = description
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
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
            self.collection = collection
            self.categories = categories
            self.salesChannels = salesChannels
            self.tags = tags
            self.metadata = metadata
            self.shippingProfile = shippingProfile
            self.translations = translations
        }
    }
}

extension Medusa.AdminProduct.Status {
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

extension Medusa.AdminProduct {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case proposed
        case published
        case rejected
        case other(String)
    }
}
