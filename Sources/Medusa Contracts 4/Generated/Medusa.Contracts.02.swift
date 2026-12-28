import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts4.Admin.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func create(_ query: MedusaContracts4.Admin.Products.Export.Request.CreateQuery) async throws(Medusa.Failure) -> Medusa.AdminExportProductResponse
        }
    }
}

extension MedusaContracts4.Admin.Products.Export: HTTP.Interface {}

extension MedusaContracts4.Admin.Products.Export.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/products/export"
        HTTP.Query.form(MedusaContracts4.Admin.Products.Export.Request.CreateQuery.self)
    }
}

extension MedusaContracts4.Admin.Products.Export {
    public enum Request {}
}

extension MedusaContracts4.Admin.Products.Export.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var tags: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Tags?
        public var variants: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants?
        public var title: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Title?
        public var status: [MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Status]?
        public var id: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Id?
        public var salesChannelId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.SalesChannelId?
        public var createdAt: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.CreatedAt?
        public var updatedAt: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.UpdatedAt?
        public var handle: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Handle?
        public var isGiftcard: Bool?
        public var collectionId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.CollectionId?
        public var typeId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.TypeId?
        public var deletedAt: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.DeletedAt?
        public var order: String?
        public var q: String?
        public var categoryId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.CategoryId?
        public var limit: Double?
        public var offset: Double?
        public var withDeleted: Bool?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        public var priceListId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.PriceListId?
        public var externalId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.ExternalId?
        public var tagId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.TagId?
        public var optionId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.OptionId?
        public var optionValueId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.OptionValueId?

        @inline(never)
        public init(
            fields: String? = nil,
            tags: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Tags? = nil,
            variants: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants? = nil,
            title: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Title? = nil,
            status: [MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Status]? = nil,
            id: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Id? = nil,
            salesChannelId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.SalesChannelId? = nil,
            createdAt: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.CreatedAt? = nil,
            updatedAt: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.UpdatedAt? = nil,
            handle: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Handle? = nil,
            isGiftcard: Bool? = nil,
            collectionId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.CollectionId? = nil,
            typeId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.TypeId? = nil,
            deletedAt: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.DeletedAt? = nil,
            order: String? = nil,
            q: String? = nil,
            categoryId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.CategoryId? = nil,
            limit: Double? = nil,
            offset: Double? = nil,
            withDeleted: Bool? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            priceListId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.PriceListId? = nil,
            externalId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.ExternalId? = nil,
            tagId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.TagId? = nil,
            optionId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.OptionId? = nil,
            optionValueId: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.OptionValueId? = nil
        ) {
            self.fields = fields
            self.tags = tags
            self.variants = variants
            self.title = title
            self.status = status
            self.id = id
            self.salesChannelId = salesChannelId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.handle = handle
            self.isGiftcard = isGiftcard
            self.collectionId = collectionId
            self.typeId = typeId
            self.deletedAt = deletedAt
            self.order = order
            self.q = q
            self.categoryId = categoryId
            self.limit = limit
            self.offset = offset
            self.withDeleted = withDeleted
            self.and = and
            self.or = or
            self.priceListId = priceListId
            self.externalId = externalId
            self.tagId = tagId
            self.optionId = optionId
            self.optionValueId = optionValueId
        }
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Sku.SkuValue.Eq {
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Sku.SkuValue.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .not(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .not(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Sku.SkuValue {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Sku.SkuValue {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case not([String: String])
        case list([String])
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Sku {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Sku.SkuValue.fields, node) { return .sku(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .sku(let value): try MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Sku.SkuValue.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Sku {
    @Form(keys: .snake, arrays: .repeated)
    public struct SkuValue: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Sku.SkuValue.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Sku.SkuValue.Not?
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
            eq: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Sku.SkuValue.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Sku.SkuValue.Not? = nil,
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Ean.EanValue.Eq {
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Ean.EanValue.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .not(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .not(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Ean.EanValue {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Ean.EanValue {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case not([String: String])
        case list([String])
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Ean {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Ean.EanValue.fields, node) { return .ean(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .ean(let value): try MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Ean.EanValue.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Ean {
    @Form(keys: .snake, arrays: .repeated)
    public struct EanValue: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Ean.EanValue.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Ean.EanValue.Not?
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
            eq: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Ean.EanValue.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Ean.EanValue.Not? = nil,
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Upc.UpcValue.Eq {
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Upc.UpcValue.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .not(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .not(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Upc.UpcValue {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Upc.UpcValue {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case not([String: String])
        case list([String])
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Upc {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Upc.UpcValue.fields, node) { return .upc(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .upc(let value): try MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Upc.UpcValue.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Upc {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpcValue: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Upc.UpcValue.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Upc.UpcValue.Not?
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
            eq: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Upc.UpcValue.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Upc.UpcValue.Not? = nil,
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Barcode.BarcodeValue.Eq {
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Barcode.BarcodeValue.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .not(value) }
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .not(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Barcode.BarcodeValue {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Barcode.BarcodeValue {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case not([String: String])
        case list([String])
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Barcode {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Medusa.read(MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Barcode.BarcodeValue.fields, node) { return .barcode(value) }
                if let value = Medusa.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .barcode(let value): try MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Barcode.BarcodeValue.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Barcode {
    @Form(keys: .snake, arrays: .repeated)
    public struct BarcodeValue: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Barcode.BarcodeValue.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Barcode.BarcodeValue.Not?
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
            eq: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Barcode.BarcodeValue.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Barcode.BarcodeValue.Not? = nil,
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants {
    @Form(keys: .snake, arrays: .repeated)
    public struct Options: Hashable, Sendable, Form.Coded {
        public var value: String?
        public var optionId: String?
        public var option: [String: String]?

        public init(value: String? = nil, optionId: String? = nil, option: [String: String]? = nil) {
            self.value = value
            self.optionId = optionId
            self.option = option
        }
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants {
    public indirect enum Sku: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
        case sku(MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Sku.SkuValue)
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants {
    public indirect enum Ean: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
        case ean(MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Ean.EanValue)
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants {
    public indirect enum Upc: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
        case upc(MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Upc.UpcValue)
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants {
    public indirect enum Barcode: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
        case barcode(MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Barcode.BarcodeValue)
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Title {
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Status {
    public var description: String { rawValue }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Id {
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.SalesChannelId {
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.CreatedAt.Eq {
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.CreatedAt.Not {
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.CreatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.CreatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.UpdatedAt.Eq {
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.UpdatedAt.Not {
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.UpdatedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.UpdatedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Handle {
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.CollectionId {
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.TypeId {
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.DeletedAt.Eq {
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.DeletedAt.Not {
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.DeletedAt {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.DeletedAt {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
        case list([String])
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.CategoryId {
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.PriceListId {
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.ExternalId {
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.TagId {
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.OptionId {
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery.OptionValueId {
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct Tags: Hashable, Sendable, Form.Coded {
        public var id: [String]?

        public init(id: [String]? = nil) {
            self.id = id
        }
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct Variants: Hashable, Sendable, Form.Coded {
        public var options: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Options?
        public var sku: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Sku?
        public var ean: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Ean?
        public var upc: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Upc?
        public var barcode: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Barcode?

        public init(
            options: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Options? = nil,
            sku: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Sku? = nil,
            ean: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Ean? = nil,
            upc: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Upc? = nil,
            barcode: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Barcode? = nil
        ) {
            self.options = options
            self.sku = sku
            self.ean = ean
            self.upc = upc
            self.barcode = barcode
        }
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery {
    public indirect enum Title: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case draft
        case proposed
        case published
        case rejected
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery {
    public indirect enum SalesChannelId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.CreatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.CreatedAt.Not?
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
            eq: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.CreatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.CreatedAt.Not? = nil,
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdatedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.UpdatedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.UpdatedAt.Not?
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
            eq: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.UpdatedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.UpdatedAt.Not? = nil,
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery {
    public indirect enum Handle: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery {
    public indirect enum CollectionId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery {
    public indirect enum TypeId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeletedAt: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.DeletedAt.Eq?
        @Named("$ne")
        public var ne: String?
        @Named("$in")
        public var `in`: [String]?
        @Named("$nin")
        public var nin: [String]?
        @Named("$not")
        public var not: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.DeletedAt.Not?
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
            eq: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.DeletedAt.Eq? = nil,
            ne: String? = nil,
            in: [String]? = nil,
            nin: [String]? = nil,
            not: MedusaContracts4.Admin.Products.Export.Request.CreateQuery.DeletedAt.Not? = nil,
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

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery {
    public indirect enum CategoryId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery {
    public indirect enum PriceListId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery {
    public indirect enum ExternalId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery {
    public indirect enum TagId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery {
    public indirect enum OptionId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts4.Admin.Products.Export.Request.CreateQuery {
    public indirect enum OptionValueId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
