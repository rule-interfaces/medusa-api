import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

extension MedusaContracts3.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Products: Products.Interface, Sendable {
        public protocol Interface {
            var batch: MedusaContracts3.Admin.Products.Batch { get }
            var export: MedusaContracts3.Admin.Products.Export { get }
            var `import`: MedusaContracts3.Admin.Products.Import { get }
            var imports: MedusaContracts3.Admin.Products.Imports { get }
            var images: MedusaContracts3.Admin.Products.Images { get }
            var options: MedusaContracts3.Admin.Products.Options { get }
            var variants: MedusaContracts3.Admin.Products.Variants { get }
            func list(_ query: MedusaContracts3.Admin.Products.Request.ListQuery) async throws(Medusa.Failure) -> MedusaContracts3.Admin.Products.Reply.List
            func create(
                _ query: MedusaContracts3.Admin.Products.Request.CreateQuery,
                _ request: MedusaContracts3.Admin.Products.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminProductResponse
            func get(id: String, _ query: MedusaContracts3.Admin.Products.Request.GetQuery) async throws(Medusa.Failure) -> Medusa.AdminProductResponse
            func update(
                id: String,
                _ query: MedusaContracts3.Admin.Products.Request.UpdateQuery,
                _ request: MedusaContracts3.Admin.Products.Request.Update
            ) async throws(Medusa.Failure) -> Medusa.AdminProductResponse
            func delete(id: String) async throws(Medusa.Failure) -> Medusa.AdminProductDeleteResponse
        }
    }
}

extension MedusaContracts3.Admin.Products: HTTP.Interface {}

extension MedusaContracts3.Admin.Products.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/products"
        HTTP.Query.form(MedusaContracts3.Admin.Products.Request.ListQuery.self)
    }
}

extension MedusaContracts3.Admin.Products.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/products"
        HTTP.Query.form(MedusaContracts3.Admin.Products.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts3.Admin.Products.Request.Create.self)
    }
}

extension MedusaContracts3.Admin.Products.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/products"
        \.id
        HTTP.Query.form(MedusaContracts3.Admin.Products.Request.GetQuery.self)
    }
}

extension MedusaContracts3.Admin.Products.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("admin/products/batch", "admin/products/export", "admin/products/import", "admin/products/imports")
        "admin/products"
        \.id
        HTTP.Query.form(MedusaContracts3.Admin.Products.Request.UpdateQuery.self)
        HTTP.Body.json(MedusaContracts3.Admin.Products.Request.Update.self)
    }
}

extension MedusaContracts3.Admin.Products.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/products"
        \.id
    }
}

extension MedusaContracts3.Admin.Products {
    public enum Request {}
}

extension MedusaContracts3.Admin.Products.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var priceListId: MedusaContracts3.Admin.Products.Request.ListQuery.PriceListId?
        public var q: String?
        public var status: [MedusaContracts3.Admin.Products.Request.ListQuery.Status]?
        public var salesChannelId: MedusaContracts3.Admin.Products.Request.ListQuery.SalesChannelId?
        public var title: MedusaContracts3.Admin.Products.Request.ListQuery.Title?
        public var handle: MedusaContracts3.Admin.Products.Request.ListQuery.Handle?
        public var id: MedusaContracts3.Admin.Products.Request.ListQuery.Id?
        public var isGiftcard: Bool?
        public var typeId: MedusaContracts3.Admin.Products.Request.ListQuery.TypeId?
        public var categoryId: MedusaContracts3.Admin.Products.Request.ListQuery.CategoryId?
        public var createdAt: MedusaContracts3.Admin.Products.Request.ListQuery.CreatedAt?
        public var updatedAt: MedusaContracts3.Admin.Products.Request.ListQuery.UpdatedAt?
        public var deletedAt: MedusaContracts3.Admin.Products.Request.ListQuery.DeletedAt?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        public var collectionId: MedusaContracts3.Admin.Products.Request.ListQuery.CollectionId?
        public var variants: MedusaContracts3.Admin.Products.Request.ListQuery.Variants?
        public var withDeleted: Bool?
        public var externalId: MedusaContracts3.Admin.Products.Request.ListQuery.ExternalId?
        public var tagId: MedusaContracts3.Admin.Products.Request.ListQuery.TagId?
        public var optionId: MedusaContracts3.Admin.Products.Request.ListQuery.OptionId?
        public var optionValueId: MedusaContracts3.Admin.Products.Request.ListQuery.OptionValueId?

        @inline(never)
        public init(
            fields: String? = nil,
            offset: Double? = nil,
            limit: Double? = nil,
            order: String? = nil,
            priceListId: MedusaContracts3.Admin.Products.Request.ListQuery.PriceListId? = nil,
            q: String? = nil,
            status: [MedusaContracts3.Admin.Products.Request.ListQuery.Status]? = nil,
            salesChannelId: MedusaContracts3.Admin.Products.Request.ListQuery.SalesChannelId? = nil,
            title: MedusaContracts3.Admin.Products.Request.ListQuery.Title? = nil,
            handle: MedusaContracts3.Admin.Products.Request.ListQuery.Handle? = nil,
            id: MedusaContracts3.Admin.Products.Request.ListQuery.Id? = nil,
            isGiftcard: Bool? = nil,
            typeId: MedusaContracts3.Admin.Products.Request.ListQuery.TypeId? = nil,
            categoryId: MedusaContracts3.Admin.Products.Request.ListQuery.CategoryId? = nil,
            createdAt: MedusaContracts3.Admin.Products.Request.ListQuery.CreatedAt? = nil,
            updatedAt: MedusaContracts3.Admin.Products.Request.ListQuery.UpdatedAt? = nil,
            deletedAt: MedusaContracts3.Admin.Products.Request.ListQuery.DeletedAt? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            collectionId: MedusaContracts3.Admin.Products.Request.ListQuery.CollectionId? = nil,
            variants: MedusaContracts3.Admin.Products.Request.ListQuery.Variants? = nil,
            withDeleted: Bool? = nil,
            externalId: MedusaContracts3.Admin.Products.Request.ListQuery.ExternalId? = nil,
            tagId: MedusaContracts3.Admin.Products.Request.ListQuery.TagId? = nil,
            optionId: MedusaContracts3.Admin.Products.Request.ListQuery.OptionId? = nil,
            optionValueId: MedusaContracts3.Admin.Products.Request.ListQuery.OptionValueId? = nil
        ) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.priceListId = priceListId
            self.q = q
            self.status = status
            self.salesChannelId = salesChannelId
            self.title = title
            self.handle = handle
            self.id = id
            self.isGiftcard = isGiftcard
            self.typeId = typeId
            self.categoryId = categoryId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.and = and
            self.or = or
            self.collectionId = collectionId
            self.variants = variants
            self.withDeleted = withDeleted
            self.externalId = externalId
            self.tagId = tagId
            self.optionId = optionId
            self.optionValueId = optionValueId
        }
    }
}

extension MedusaContracts3.Admin.Products.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts3.Admin.Products.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var subtitle: String?
        public var description: String?
        public var isGiftcard: Bool?
        public var discountable: Bool?
        public var images: [MedusaContracts3.Admin.Products.Request.Create.Images]?
        public var thumbnail: String?
        public var handle: String?
        public var status: MedusaContracts3.Admin.Products.Request.Create.Status?
        public var typeId: String?
        public var collectionId: String?
        public var categories: [MedusaContracts3.Admin.Products.Request.Create.Categories]?
        public var tags: [MedusaContracts3.Admin.Products.Request.Create.Tags]?
        public var options: [MedusaContracts3.Admin.Products.Request.Create.Options]?
        public var variants: [Medusa.AdminCreateProductVariant]?
        public var salesChannels: [MedusaContracts3.Admin.Products.Request.Create.SalesChannels]?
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
        public var additionalData: JSON?

        public init(
            title: String,
            subtitle: String? = nil,
            description: String? = nil,
            isGiftcard: Bool? = nil,
            discountable: Bool? = nil,
            images: [MedusaContracts3.Admin.Products.Request.Create.Images]? = nil,
            thumbnail: String? = nil,
            handle: String? = nil,
            status: MedusaContracts3.Admin.Products.Request.Create.Status? = nil,
            typeId: String? = nil,
            collectionId: String? = nil,
            categories: [MedusaContracts3.Admin.Products.Request.Create.Categories]? = nil,
            tags: [MedusaContracts3.Admin.Products.Request.Create.Tags]? = nil,
            options: [MedusaContracts3.Admin.Products.Request.Create.Options]? = nil,
            variants: [Medusa.AdminCreateProductVariant]? = nil,
            salesChannels: [MedusaContracts3.Admin.Products.Request.Create.SalesChannels]? = nil,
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
            additionalData: JSON? = nil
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
            self.additionalData = additionalData
        }
    }
}

extension MedusaContracts3.Admin.Products.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts3.Admin.Products.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts3.Admin.Products.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var subtitle: String?
        public var description: String?
        public var isGiftcard: Bool?
        public var discountable: Bool?
        public var images: [MedusaContracts3.Admin.Products.Request.Update.Images]?
        public var thumbnail: String?
        public var handle: String?
        public var status: MedusaContracts3.Admin.Products.Request.Update.Status?
        public var typeId: String?
        public var collectionId: String?
        public var categories: [MedusaContracts3.Admin.Products.Request.Update.Categories]?
        public var tags: [MedusaContracts3.Admin.Products.Request.Update.Tags]?
        public var options: [Medusa.AdminUpdateProductOption]?
        public var variants: [MedusaContracts3.Admin.Products.Request.Update.Variants]?
        public var salesChannels: [MedusaContracts3.Admin.Products.Request.Update.SalesChannels]?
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
        public var additionalData: JSON?

        public init(
            title: String? = nil,
            subtitle: String? = nil,
            description: String? = nil,
            isGiftcard: Bool? = nil,
            discountable: Bool? = nil,
            images: [MedusaContracts3.Admin.Products.Request.Update.Images]? = nil,
            thumbnail: String? = nil,
            handle: String? = nil,
            status: MedusaContracts3.Admin.Products.Request.Update.Status? = nil,
            typeId: String? = nil,
            collectionId: String? = nil,
            categories: [MedusaContracts3.Admin.Products.Request.Update.Categories]? = nil,
            tags: [MedusaContracts3.Admin.Products.Request.Update.Tags]? = nil,
            options: [Medusa.AdminUpdateProductOption]? = nil,
            variants: [MedusaContracts3.Admin.Products.Request.Update.Variants]? = nil,
            salesChannels: [MedusaContracts3.Admin.Products.Request.Update.SalesChannels]? = nil,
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
            additionalData: JSON? = nil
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
            self.additionalData = additionalData
        }
    }
}

extension MedusaContracts3.Admin.Products {
    public enum Reply {}
}

extension MedusaContracts3.Admin.Products.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var products: [JSON]

        public init(limit: Double, offset: Double, count: Double, products: [JSON]) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.products = products
        }
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.PriceListId {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.SalesChannelId {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Title {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Handle {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Id {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.TypeId {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.CategoryId {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.CreatedAt.Eq {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.CreatedAt.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .object(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.CreatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.CreatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.UpdatedAt.Eq {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.UpdatedAt.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .object(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.UpdatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.UpdatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.DeletedAt.Eq {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.DeletedAt.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .object(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.DeletedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.DeletedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.CollectionId {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Variants.Id {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Variants.CreatedAt.Eq {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Variants.CreatedAt.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .object(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Variants.CreatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Variants.CreatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Variants.UpdatedAt.Eq {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Variants.UpdatedAt.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .object(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Variants.UpdatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Variants.UpdatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Variants.DeletedAt.Eq {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Variants.DeletedAt.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .object(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Variants.DeletedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Variants.DeletedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Variants.Ean {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Variants.Upc {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Variants.Barcode {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Variants.Sku {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Variants {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Variants {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.CreatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.CreatedAt.Not?
        @Named("$gt")
        public var gt: String?
        @Named("$gte")
        public var gte: String?
        @Named("$lt")
        public var lt: String?
        @Named("$lte")
        public var lte: String?
        @Named("$like")
        public var like: String?
        @Named("$re")
        public var re: String?
        @Named("$ilike")
        public var ilike: String?
        @Named("$fulltext")
        public var fulltext: String?
        @Named("$overlap")
        public var overlap: [String]?
        @Named("$contains")
        public var contains: [String]?
        @Named("$contained")
        public var contained: [String]?
        @Named("$exists")
        public var exists: Bool?

        public init(
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            eq: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.CreatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.CreatedAt.Not? = nil,
            gt: String? = nil,
            gte: String? = nil,
            lt: String? = nil,
            lte: String? = nil,
            like: String? = nil,
            re: String? = nil,
            ilike: String? = nil,
            fulltext: String? = nil,
            overlap: [String]? = nil,
            contains: [String]? = nil,
            contained: [String]? = nil,
            exists: Bool? = nil
        ) {
            self.and = and
            self.or = or
            self.eq = eq
            self.ne = ne
            self.`in` = `in`
            self.nin = nin
            self.not = not
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
            self.like = like
            self.re = re
            self.ilike = ilike
            self.fulltext = fulltext
            self.overlap = overlap
            self.contains = contains
            self.contained = contained
            self.exists = exists
        }
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Variants {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.UpdatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.UpdatedAt.Not?
        @Named("$gt")
        public var gt: String?
        @Named("$gte")
        public var gte: String?
        @Named("$lt")
        public var lt: String?
        @Named("$lte")
        public var lte: String?
        @Named("$like")
        public var like: String?
        @Named("$re")
        public var re: String?
        @Named("$ilike")
        public var ilike: String?
        @Named("$fulltext")
        public var fulltext: String?
        @Named("$overlap")
        public var overlap: [String]?
        @Named("$contains")
        public var contains: [String]?
        @Named("$contained")
        public var contained: [String]?
        @Named("$exists")
        public var exists: Bool?

        public init(
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            eq: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.UpdatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.UpdatedAt.Not? = nil,
            gt: String? = nil,
            gte: String? = nil,
            lt: String? = nil,
            lte: String? = nil,
            like: String? = nil,
            re: String? = nil,
            ilike: String? = nil,
            fulltext: String? = nil,
            overlap: [String]? = nil,
            contains: [String]? = nil,
            contained: [String]? = nil,
            exists: Bool? = nil
        ) {
            self.and = and
            self.or = or
            self.eq = eq
            self.ne = ne
            self.`in` = `in`
            self.nin = nin
            self.not = not
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
            self.like = like
            self.re = re
            self.ilike = ilike
            self.fulltext = fulltext
            self.overlap = overlap
            self.contains = contains
            self.contained = contained
            self.exists = exists
        }
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Variants {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeletedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.DeletedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.DeletedAt.Not?
        @Named("$gt")
        public var gt: String?
        @Named("$gte")
        public var gte: String?
        @Named("$lt")
        public var lt: String?
        @Named("$lte")
        public var lte: String?
        @Named("$like")
        public var like: String?
        @Named("$re")
        public var re: String?
        @Named("$ilike")
        public var ilike: String?
        @Named("$fulltext")
        public var fulltext: String?
        @Named("$overlap")
        public var overlap: [String]?
        @Named("$contains")
        public var contains: [String]?
        @Named("$contained")
        public var contained: [String]?
        @Named("$exists")
        public var exists: Bool?

        public init(
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            eq: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.DeletedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.DeletedAt.Not? = nil,
            gt: String? = nil,
            gte: String? = nil,
            lt: String? = nil,
            lte: String? = nil,
            like: String? = nil,
            re: String? = nil,
            ilike: String? = nil,
            fulltext: String? = nil,
            overlap: [String]? = nil,
            contains: [String]? = nil,
            contained: [String]? = nil,
            exists: Bool? = nil
        ) {
            self.and = and
            self.or = or
            self.eq = eq
            self.ne = ne
            self.`in` = `in`
            self.nin = nin
            self.not = not
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
            self.like = like
            self.re = re
            self.ilike = ilike
            self.fulltext = fulltext
            self.overlap = overlap
            self.contains = contains
            self.contained = contained
            self.exists = exists
        }
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Variants {
    public indirect enum Ean: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Variants {
    public indirect enum Upc: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Variants {
    public indirect enum Barcode: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.Variants {
    public indirect enum Sku: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.ExternalId {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.TagId {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.OptionId {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery.OptionValueId {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery {
    public indirect enum PriceListId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case draft
        case proposed
        case published
        case rejected
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery {
    public indirect enum SalesChannelId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery {
    public indirect enum Title: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery {
    public indirect enum Handle: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery {
    public indirect enum TypeId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery {
    public indirect enum CategoryId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts3.Admin.Products.Request.ListQuery.CreatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts3.Admin.Products.Request.ListQuery.CreatedAt.Not?
        @Named("$gt")
        public var gt: String?
        @Named("$gte")
        public var gte: String?
        @Named("$lt")
        public var lt: String?
        @Named("$lte")
        public var lte: String?
        @Named("$like")
        public var like: String?
        @Named("$re")
        public var re: String?
        @Named("$ilike")
        public var ilike: String?
        @Named("$fulltext")
        public var fulltext: String?
        @Named("$overlap")
        public var overlap: [String]?
        @Named("$contains")
        public var contains: [String]?
        @Named("$contained")
        public var contained: [String]?
        @Named("$exists")
        public var exists: Bool?

        public init(
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            eq: MedusaContracts3.Admin.Products.Request.ListQuery.CreatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts3.Admin.Products.Request.ListQuery.CreatedAt.Not? = nil,
            gt: String? = nil,
            gte: String? = nil,
            lt: String? = nil,
            lte: String? = nil,
            like: String? = nil,
            re: String? = nil,
            ilike: String? = nil,
            fulltext: String? = nil,
            overlap: [String]? = nil,
            contains: [String]? = nil,
            contained: [String]? = nil,
            exists: Bool? = nil
        ) {
            self.and = and
            self.or = or
            self.eq = eq
            self.ne = ne
            self.`in` = `in`
            self.nin = nin
            self.not = not
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
            self.like = like
            self.re = re
            self.ilike = ilike
            self.fulltext = fulltext
            self.overlap = overlap
            self.contains = contains
            self.contained = contained
            self.exists = exists
        }
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts3.Admin.Products.Request.ListQuery.UpdatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts3.Admin.Products.Request.ListQuery.UpdatedAt.Not?
        @Named("$gt")
        public var gt: String?
        @Named("$gte")
        public var gte: String?
        @Named("$lt")
        public var lt: String?
        @Named("$lte")
        public var lte: String?
        @Named("$like")
        public var like: String?
        @Named("$re")
        public var re: String?
        @Named("$ilike")
        public var ilike: String?
        @Named("$fulltext")
        public var fulltext: String?
        @Named("$overlap")
        public var overlap: [String]?
        @Named("$contains")
        public var contains: [String]?
        @Named("$contained")
        public var contained: [String]?
        @Named("$exists")
        public var exists: Bool?

        public init(
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            eq: MedusaContracts3.Admin.Products.Request.ListQuery.UpdatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts3.Admin.Products.Request.ListQuery.UpdatedAt.Not? = nil,
            gt: String? = nil,
            gte: String? = nil,
            lt: String? = nil,
            lte: String? = nil,
            like: String? = nil,
            re: String? = nil,
            ilike: String? = nil,
            fulltext: String? = nil,
            overlap: [String]? = nil,
            contains: [String]? = nil,
            contained: [String]? = nil,
            exists: Bool? = nil
        ) {
            self.and = and
            self.or = or
            self.eq = eq
            self.ne = ne
            self.`in` = `in`
            self.nin = nin
            self.not = not
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
            self.like = like
            self.re = re
            self.ilike = ilike
            self.fulltext = fulltext
            self.overlap = overlap
            self.contains = contains
            self.contained = contained
            self.exists = exists
        }
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeletedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts3.Admin.Products.Request.ListQuery.DeletedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts3.Admin.Products.Request.ListQuery.DeletedAt.Not?
        @Named("$gt")
        public var gt: String?
        @Named("$gte")
        public var gte: String?
        @Named("$lt")
        public var lt: String?
        @Named("$lte")
        public var lte: String?
        @Named("$like")
        public var like: String?
        @Named("$re")
        public var re: String?
        @Named("$ilike")
        public var ilike: String?
        @Named("$fulltext")
        public var fulltext: String?
        @Named("$overlap")
        public var overlap: [String]?
        @Named("$contains")
        public var contains: [String]?
        @Named("$contained")
        public var contained: [String]?
        @Named("$exists")
        public var exists: Bool?

        public init(
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            eq: MedusaContracts3.Admin.Products.Request.ListQuery.DeletedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts3.Admin.Products.Request.ListQuery.DeletedAt.Not? = nil,
            gt: String? = nil,
            gte: String? = nil,
            lt: String? = nil,
            lte: String? = nil,
            like: String? = nil,
            re: String? = nil,
            ilike: String? = nil,
            fulltext: String? = nil,
            overlap: [String]? = nil,
            contains: [String]? = nil,
            contained: [String]? = nil,
            exists: Bool? = nil
        ) {
            self.and = and
            self.or = or
            self.eq = eq
            self.ne = ne
            self.`in` = `in`
            self.nin = nin
            self.not = not
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
            self.like = like
            self.re = re
            self.ilike = ilike
            self.fulltext = fulltext
            self.overlap = overlap
            self.contains = contains
            self.contained = contained
            self.exists = exists
        }
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery {
    public indirect enum CollectionId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct Variants: Hashable, Sendable, Form.Coded {
        public var id: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.Id?
        public var manageInventory: Bool?
        public var allowBackorder: Bool?
        public var createdAt: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.CreatedAt?
        public var updatedAt: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.UpdatedAt?
        public var deletedAt: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.DeletedAt?
        public var limit: Double?
        public var offset: Double?
        public var order: String?
        public var fields: String?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        public var ean: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.Ean?
        public var upc: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.Upc?
        public var barcode: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.Barcode?
        public var withDeleted: Bool?
        public var sku: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.Sku?

        @inline(never)
        public init(
            id: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.Id? = nil,
            manageInventory: Bool? = nil,
            allowBackorder: Bool? = nil,
            createdAt: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.CreatedAt? = nil,
            updatedAt: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.UpdatedAt? = nil,
            deletedAt: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.DeletedAt? = nil,
            limit: Double? = nil,
            offset: Double? = nil,
            order: String? = nil,
            fields: String? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            ean: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.Ean? = nil,
            upc: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.Upc? = nil,
            barcode: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.Barcode? = nil,
            withDeleted: Bool? = nil,
            sku: MedusaContracts3.Admin.Products.Request.ListQuery.Variants.Sku? = nil
        ) {
            self.id = id
            self.manageInventory = manageInventory
            self.allowBackorder = allowBackorder
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.limit = limit
            self.offset = offset
            self.order = order
            self.fields = fields
            self.and = and
            self.or = or
            self.ean = ean
            self.upc = upc
            self.barcode = barcode
            self.withDeleted = withDeleted
            self.sku = sku
        }
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery {
    public indirect enum ExternalId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery {
    public indirect enum TagId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery {
    public indirect enum OptionId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.ListQuery {
    public indirect enum OptionValueId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Request.Create.Status {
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

extension MedusaContracts3.Admin.Products.Request.Create.Options {
    public static var coder: Medusa.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Medusa.has(json, ["title", "values"]) { return .adminCreateProductOption(try Medusa.AdminCreateProductOption.coder.parse(json: json)) }
                if json.isObject && Medusa.has(json, ["id"]) { return .id(try MedusaContracts3.Admin.Products.Request.Create.Options.Id.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .adminCreateProductOption(let value): try Medusa.AdminCreateProductOption.coder.json(value)
                case .id(let value): try MedusaContracts3.Admin.Products.Request.Create.Options.Id.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MedusaContracts3.Admin.Products.Request.Create.Options {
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

extension MedusaContracts3.Admin.Products.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Images: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension MedusaContracts3.Admin.Products.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case proposed
        case published
        case rejected
        case other(String)
    }
}

extension MedusaContracts3.Admin.Products.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Categories: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension MedusaContracts3.Admin.Products.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension MedusaContracts3.Admin.Products.Request.Create {
    public enum Options: Hashable, Sendable, JSON.Coded {
        indirect case adminCreateProductOption(Medusa.AdminCreateProductOption)
        indirect case id(MedusaContracts3.Admin.Products.Request.Create.Options.Id)
        case other(JSON)
    }
}

extension MedusaContracts3.Admin.Products.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SalesChannels: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension MedusaContracts3.Admin.Products.Request.Update.Status {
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

extension MedusaContracts3.Admin.Products.Request.Update.Variants {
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

extension MedusaContracts3.Admin.Products.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Images: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension MedusaContracts3.Admin.Products.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case proposed
        case published
        case rejected
        case other(String)
    }
}

extension MedusaContracts3.Admin.Products.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Categories: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension MedusaContracts3.Admin.Products.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension MedusaContracts3.Admin.Products.Request.Update {
    public enum Variants: Hashable, Sendable, JSON.Coded {
        indirect case adminCreateProductVariant(Medusa.AdminCreateProductVariant)
        indirect case adminUpdateProductVariant(Medusa.AdminUpdateProductVariant)
        case other(JSON)
    }
}

extension MedusaContracts3.Admin.Products.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SalesChannels: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
