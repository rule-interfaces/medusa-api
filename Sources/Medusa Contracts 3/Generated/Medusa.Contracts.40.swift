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

extension MedusaContracts3.Admin.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Variants: Variants.Interface, Sendable {
        public protocol Interface {
            var batch: MedusaContracts3.Admin.Products.Variants.Batch { get }
            var inventoryItems: MedusaContracts3.Admin.Products.Variants.InventoryItems { get }
            var images: MedusaContracts3.Admin.Products.Variants.Images { get }
            func list(id: String, _ query: MedusaContracts3.Admin.Products.Variants.Request.ListQuery) async throws(Medusa.Failure) -> MedusaContracts3.Admin.Products.Variants.Reply.List
            func create(
                id: String,
                _ query: MedusaContracts3.Admin.Products.Variants.Request.CreateQuery,
                _ request: MedusaContracts3.Admin.Products.Variants.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminProductResponse
            func get(id: String, variantId: String, _ query: MedusaContracts3.Admin.Products.Variants.Request.GetQuery) async throws(Medusa.Failure) -> Medusa.AdminProductVariantResponse
            func update(
                id: String,
                variantId: String,
                _ query: MedusaContracts3.Admin.Products.Variants.Request.UpdateQuery,
                _ request: MedusaContracts3.Admin.Products.Variants.Request.Update
            ) async throws(Medusa.Failure) -> Medusa.AdminProductResponse
            func delete(id: String, variantId: String, _ query: MedusaContracts3.Admin.Products.Variants.Request.DeleteQuery) async throws(Medusa.Failure) -> Medusa.AdminProductVariantDeleteResponse
        }
    }
}

extension MedusaContracts3.Admin.Products.Variants: HTTP.Interface {}

extension MedusaContracts3.Admin.Products.Variants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/products"
        \.id
        "variants"
        HTTP.Query.form(MedusaContracts3.Admin.Products.Variants.Request.ListQuery.self)
    }
}

extension MedusaContracts3.Admin.Products.Variants.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/products"
        \.id
        "variants"
        HTTP.Query.form(MedusaContracts3.Admin.Products.Variants.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts3.Admin.Products.Variants.Request.Create.self)
    }
}

extension MedusaContracts3.Admin.Products.Variants.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/products"
        \.id
        "variants"
        \.variantId
        HTTP.Query.form(MedusaContracts3.Admin.Products.Variants.Request.GetQuery.self)
    }
}

extension MedusaContracts3.Admin.Products.Variants.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("admin/products/import/{}/confirm", "admin/products/imports/{}/confirm", "admin/products/{}/variants/batch")
        "admin/products"
        \.id
        "variants"
        \.variantId
        HTTP.Query.form(MedusaContracts3.Admin.Products.Variants.Request.UpdateQuery.self)
        HTTP.Body.json(MedusaContracts3.Admin.Products.Variants.Request.Update.self)
    }
}

extension MedusaContracts3.Admin.Products.Variants.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/products"
        \.id
        "variants"
        \.variantId
        HTTP.Query.form(MedusaContracts3.Admin.Products.Variants.Request.DeleteQuery.self)
    }
}

extension MedusaContracts3.Admin.Products.Variants {
    public enum Request {}
}

extension MedusaContracts3.Admin.Products.Variants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var q: String?
        public var id: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.Id?
        public var manageInventory: Bool?
        public var allowBackorder: Bool?
        public var createdAt: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.CreatedAt?
        public var updatedAt: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.UpdatedAt?
        public var deletedAt: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.DeletedAt?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        public var withDeleted: Bool?
        public var ean: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.Ean?
        public var upc: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.Upc?
        public var barcode: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.Barcode?
        public var sku: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.Sku?

        @inline(never)
        public init(
            fields: String? = nil,
            offset: Double? = nil,
            limit: Double? = nil,
            order: String? = nil,
            q: String? = nil,
            id: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.Id? = nil,
            manageInventory: Bool? = nil,
            allowBackorder: Bool? = nil,
            createdAt: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.CreatedAt? = nil,
            updatedAt: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.UpdatedAt? = nil,
            deletedAt: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.DeletedAt? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            withDeleted: Bool? = nil,
            ean: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.Ean? = nil,
            upc: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.Upc? = nil,
            barcode: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.Barcode? = nil,
            sku: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.Sku? = nil
        ) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.q = q
            self.id = id
            self.manageInventory = manageInventory
            self.allowBackorder = allowBackorder
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.and = and
            self.or = or
            self.withDeleted = withDeleted
            self.ean = ean
            self.upc = upc
            self.barcode = barcode
            self.sku = sku
        }
    }
}

extension MedusaContracts3.Admin.Products.Variants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts3.Admin.Products.Variants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var prices: [Medusa.AdminCreateProductVariantPrice]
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
        public var options: JSON?
        public var inventoryItems: [Medusa.AdminCreateProductVariantInventoryKit]?
        public var additionalData: JSON?

        public init(
            title: String,
            prices: [Medusa.AdminCreateProductVariantPrice],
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
            options: JSON? = nil,
            inventoryItems: [Medusa.AdminCreateProductVariantInventoryKit]? = nil,
            additionalData: JSON? = nil
        ) {
            self.title = title
            self.prices = prices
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
            self.options = options
            self.inventoryItems = inventoryItems
            self.additionalData = additionalData
        }
    }
}

extension MedusaContracts3.Admin.Products.Variants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts3.Admin.Products.Variants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts3.Admin.Products.Variants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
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
        public var prices: [Medusa.AdminCreateProductVariantPrice]?
        public var options: JSON?
        public var additionalData: JSON?

        public init(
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
            prices: [Medusa.AdminCreateProductVariantPrice]? = nil,
            options: JSON? = nil,
            additionalData: JSON? = nil
        ) {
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
            self.additionalData = additionalData
        }
    }
}

extension MedusaContracts3.Admin.Products.Variants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts3.Admin.Products.Variants {
    public enum Reply {}
}

extension MedusaContracts3.Admin.Products.Variants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var variants: [Medusa.AdminProductVariant]

        public init(limit: Double, offset: Double, count: Double, variants: [Medusa.AdminProductVariant]) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.variants = variants
        }
    }
}

extension MedusaContracts3.Admin.Products.Variants.Request.ListQuery.Id {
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

extension MedusaContracts3.Admin.Products.Variants.Request.ListQuery.CreatedAt.Eq {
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

extension MedusaContracts3.Admin.Products.Variants.Request.ListQuery.CreatedAt.Not {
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

extension MedusaContracts3.Admin.Products.Variants.Request.ListQuery.CreatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Variants.Request.ListQuery.CreatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Variants.Request.ListQuery.UpdatedAt.Eq {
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

extension MedusaContracts3.Admin.Products.Variants.Request.ListQuery.UpdatedAt.Not {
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

extension MedusaContracts3.Admin.Products.Variants.Request.ListQuery.UpdatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Variants.Request.ListQuery.UpdatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Variants.Request.ListQuery.DeletedAt.Eq {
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

extension MedusaContracts3.Admin.Products.Variants.Request.ListQuery.DeletedAt.Not {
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

extension MedusaContracts3.Admin.Products.Variants.Request.ListQuery.DeletedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Variants.Request.ListQuery.DeletedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Variants.Request.ListQuery.Ean {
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

extension MedusaContracts3.Admin.Products.Variants.Request.ListQuery.Upc {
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

extension MedusaContracts3.Admin.Products.Variants.Request.ListQuery.Barcode {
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

extension MedusaContracts3.Admin.Products.Variants.Request.ListQuery.Sku {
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

extension MedusaContracts3.Admin.Products.Variants.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Variants.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.CreatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.CreatedAt.Not?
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
            eq: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.CreatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.CreatedAt.Not? = nil,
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

extension MedusaContracts3.Admin.Products.Variants.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.UpdatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.UpdatedAt.Not?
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
            eq: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.UpdatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.UpdatedAt.Not? = nil,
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

extension MedusaContracts3.Admin.Products.Variants.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeletedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.DeletedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.DeletedAt.Not?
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
            eq: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.DeletedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts3.Admin.Products.Variants.Request.ListQuery.DeletedAt.Not? = nil,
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

extension MedusaContracts3.Admin.Products.Variants.Request.ListQuery {
    public indirect enum Ean: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Variants.Request.ListQuery {
    public indirect enum Upc: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Variants.Request.ListQuery {
    public indirect enum Barcode: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts3.Admin.Products.Variants.Request.ListQuery {
    public indirect enum Sku: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
