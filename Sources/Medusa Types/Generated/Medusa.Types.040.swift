public import JSON
public import JSON_Macros
public import Medusa_Types_1

extension Medusa {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminCreateProduct: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var subtitle: String?
        public var description: String?
        public var isGiftcard: Bool?
        public var discountable: Bool?
        public var images: [Medusa.AdminCreateProduct.Images]?
        public var thumbnail: String?
        public var handle: String?
        public var status: Medusa.AdminCreateProduct.Status?
        public var typeId: String?
        public var collectionId: String?
        public var categories: [Medusa.AdminCreateProduct.Categories]?
        public var tags: [Medusa.AdminCreateProduct.Tags]?
        public var options: [Medusa.AdminCreateProduct.Options]?
        public var variants: [Medusa.AdminCreateProductVariant]?
        public var salesChannels: [Medusa.AdminCreateProduct.SalesChannels]?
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

        public init(
            title: String,
            subtitle: String? = nil,
            description: String? = nil,
            isGiftcard: Bool? = nil,
            discountable: Bool? = nil,
            images: [Medusa.AdminCreateProduct.Images]? = nil,
            thumbnail: String? = nil,
            handle: String? = nil,
            status: Medusa.AdminCreateProduct.Status? = nil,
            typeId: String? = nil,
            collectionId: String? = nil,
            categories: [Medusa.AdminCreateProduct.Categories]? = nil,
            tags: [Medusa.AdminCreateProduct.Tags]? = nil,
            options: [Medusa.AdminCreateProduct.Options]? = nil,
            variants: [Medusa.AdminCreateProductVariant]? = nil,
            salesChannels: [Medusa.AdminCreateProduct.SalesChannels]? = nil,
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
            shippingProfileId: String? = nil
        ) {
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
            self.options = options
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
        }
    }
}

extension Medusa.AdminCreateProduct.Status {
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

extension Medusa.AdminCreateProduct.Options {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["title", "values"]) { return .adminCreateProductOption(try Medusa.AdminCreateProductOption.coder.parse(json: json)) }
                if json.isObject && Medusa.has(json, ["id"]) { return .id(try Medusa.AdminCreateProduct.Options.Id.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .adminCreateProductOption(let value): try Medusa.AdminCreateProductOption.coder.json(value)
                case .id(let value): try Medusa.AdminCreateProduct.Options.Id.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Medusa.AdminCreateProduct.Options {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Id: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var valueIds: [String]?

        public init(id: String, valueIds: [String]? = nil) {
            self.id = id
            self.valueIds = valueIds
        }
    }
}

extension Medusa.AdminCreateProduct {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Images: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension Medusa.AdminCreateProduct {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case proposed
        case published
        case rejected
        case other(String)
    }
}

extension Medusa.AdminCreateProduct {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Categories: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Medusa.AdminCreateProduct {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Medusa.AdminCreateProduct {
    public enum Options: Hashable, Sendable, JSON.Coded {
        indirect case adminCreateProductOption(Medusa.AdminCreateProductOption)
        indirect case id(Medusa.AdminCreateProduct.Options.Id)
        case other(JSON)
    }
}

extension Medusa.AdminCreateProduct {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SalesChannels: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
