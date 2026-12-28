public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminBatchUpdateProduct: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var title: String?
        public var subtitle: String?
        public var description: String?
        public var isGiftcard: Bool?
        public var discountable: Bool?
        public var images: [Medusa.AdminBatchUpdateProduct.Images]?
        public var thumbnail: String?
        public var handle: String?
        public var status: Medusa.AdminBatchUpdateProduct.Status?
        public var typeId: String?
        public var collectionId: String?
        public var categories: [Medusa.AdminBatchUpdateProduct.Categories]?
        public var tags: [Medusa.AdminBatchUpdateProduct.Tags]?
        public var variants: [Medusa.AdminBatchUpdateProduct.Variants]?
        public var salesChannels: [Medusa.AdminBatchUpdateProduct.SalesChannels]?
        public var weight: Double?
        public var length: Double?
        public var height: Double?
        public var width: Double?
        public var hsCode: String?
        public var midCode: String?
        public var originCountry: String?
        public var material: String?
        public var metadata: JSON?
        public var externalId: String?
        public var shippingProfileId: String?
        public var optionIds: [String]?

        public init(
            id: String,
            title: String? = nil,
            subtitle: String? = nil,
            description: String? = nil,
            isGiftcard: Bool? = nil,
            discountable: Bool? = nil,
            images: [Medusa.AdminBatchUpdateProduct.Images]? = nil,
            thumbnail: String? = nil,
            handle: String? = nil,
            status: Medusa.AdminBatchUpdateProduct.Status? = nil,
            typeId: String? = nil,
            collectionId: String? = nil,
            categories: [Medusa.AdminBatchUpdateProduct.Categories]? = nil,
            tags: [Medusa.AdminBatchUpdateProduct.Tags]? = nil,
            variants: [Medusa.AdminBatchUpdateProduct.Variants]? = nil,
            salesChannels: [Medusa.AdminBatchUpdateProduct.SalesChannels]? = nil,
            weight: Double? = nil,
            length: Double? = nil,
            height: Double? = nil,
            width: Double? = nil,
            hsCode: String? = nil,
            midCode: String? = nil,
            originCountry: String? = nil,
            material: String? = nil,
            metadata: JSON? = nil,
            externalId: String? = nil,
            shippingProfileId: String? = nil,
            optionIds: [String]? = nil
        ) {
            self.id = id
            self.title = title
            self.subtitle = subtitle
            self.description = description
            self.isGiftcard = isGiftcard
            self.discountable = discountable
            self.images = images
            self.thumbnail = thumbnail
            self.handle = handle
            self.status = status
            self.typeId = typeId
            self.collectionId = collectionId
            self.categories = categories
            self.tags = tags
            self.variants = variants
            self.salesChannels = salesChannels
            self.weight = weight
            self.length = length
            self.height = height
            self.width = width
            self.hsCode = hsCode
            self.midCode = midCode
            self.originCountry = originCountry
            self.material = material
            self.metadata = metadata
            self.externalId = externalId
            self.shippingProfileId = shippingProfileId
            self.optionIds = optionIds
        }
    }
}

extension Medusa.AdminBatchUpdateProduct.Status {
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

extension Medusa.AdminBatchUpdateProduct.Variants {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["title", "prices"]) { return .adminCreateProductVariant(try Medusa.AdminCreateProductVariant.coder.parse(json: json)) }
                if json.isObject { return .adminUpdateProductVariant(try Medusa.AdminUpdateProductVariant.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .adminCreateProductVariant(let value): try Medusa.AdminCreateProductVariant.coder.json(value)
                case .adminUpdateProductVariant(let value): try Medusa.AdminUpdateProductVariant.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Medusa.AdminBatchUpdateProduct {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Images: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var id: String?

        public init(url: String, id: String? = nil) {
            self.url = url
            self.id = id
        }
    }
}

extension Medusa.AdminBatchUpdateProduct {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case proposed
        case published
        case rejected
        case other(String)
    }
}

extension Medusa.AdminBatchUpdateProduct {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Categories: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Medusa.AdminBatchUpdateProduct {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Medusa.AdminBatchUpdateProduct {
    public enum Variants: Hashable, Sendable, JSON.Coded {
        indirect case adminCreateProductVariant(Medusa.AdminCreateProductVariant)
        indirect case adminUpdateProductVariant(Medusa.AdminUpdateProductVariant)
        case other(JSON)
    }
}

extension Medusa.AdminBatchUpdateProduct {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SalesChannels: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
