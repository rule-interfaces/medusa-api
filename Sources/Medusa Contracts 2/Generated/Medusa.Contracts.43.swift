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

extension MedusaContracts2.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InventoryItems: InventoryItems.Interface, Sendable {
        public protocol Interface {
            var export: MedusaContracts2.Admin.InventoryItems.Export { get }
            var locationLevels: MedusaContracts2.Admin.InventoryItems.LocationLevels { get }
            func list(_ query: MedusaContracts2.Admin.InventoryItems.Request.ListQuery) async throws(Medusa.Failure) -> MedusaContracts2.Admin.InventoryItems.Reply.List
            func create(
                _ query: MedusaContracts2.Admin.InventoryItems.Request.CreateQuery,
                _ request: MedusaContracts2.Admin.InventoryItems.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminInventoryItemResponse
            func get(id: String, _ query: MedusaContracts2.Admin.InventoryItems.Request.GetQuery) async throws(Medusa.Failure) -> Medusa.AdminInventoryItemResponse
            func update(
                id: String,
                _ query: MedusaContracts2.Admin.InventoryItems.Request.UpdateQuery,
                _ request: MedusaContracts2.Admin.InventoryItems.Request.Update
            ) async throws(Medusa.Failure) -> Medusa.AdminInventoryItemResponse
            func delete(id: String) async throws(Medusa.Failure) -> MedusaContracts2.Admin.InventoryItems.Reply.Delete
        }
    }
}

extension MedusaContracts2.Admin.InventoryItems: HTTP.Interface {}

extension MedusaContracts2.Admin.InventoryItems.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/inventory-items"
        HTTP.Query.form(MedusaContracts2.Admin.InventoryItems.Request.ListQuery.self)
    }
}

extension MedusaContracts2.Admin.InventoryItems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/inventory-items"
        HTTP.Query.form(MedusaContracts2.Admin.InventoryItems.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts2.Admin.InventoryItems.Request.Create.self)
    }
}

extension MedusaContracts2.Admin.InventoryItems.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/inventory-items"
        \.id
        HTTP.Query.form(MedusaContracts2.Admin.InventoryItems.Request.GetQuery.self)
    }
}

extension MedusaContracts2.Admin.InventoryItems.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("admin/inventory-items/export")
        "admin/inventory-items"
        \.id
        HTTP.Query.form(MedusaContracts2.Admin.InventoryItems.Request.UpdateQuery.self)
        HTTP.Body.json(MedusaContracts2.Admin.InventoryItems.Request.Update.self)
    }
}

extension MedusaContracts2.Admin.InventoryItems.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/inventory-items"
        \.id
    }
}

extension MedusaContracts2.Admin.InventoryItems {
    public enum Request {}
}

extension MedusaContracts2.Admin.InventoryItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var q: String?
        public var id: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Id?
        public var sku: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Sku?
        public var originCountry: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.OriginCountry?
        public var midCode: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.MidCode?
        public var hsCode: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.HsCode?
        public var material: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Material?
        public var requiresShipping: Bool?
        public var weight: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Weight?
        public var length: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Length?
        public var height: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Height?
        public var width: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Width?
        public var locationLevels: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.LocationLevels?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        public var withDeleted: Bool?

        public init(
            fields: String? = nil,
            offset: Double? = nil,
            limit: Double? = nil,
            order: String? = nil,
            q: String? = nil,
            id: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Id? = nil,
            sku: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Sku? = nil,
            originCountry: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.OriginCountry? = nil,
            midCode: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.MidCode? = nil,
            hsCode: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.HsCode? = nil,
            material: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Material? = nil,
            requiresShipping: Bool? = nil,
            weight: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Weight? = nil,
            length: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Length? = nil,
            height: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Height? = nil,
            width: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Width? = nil,
            locationLevels: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.LocationLevels? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            withDeleted: Bool? = nil
        ) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.q = q
            self.id = id
            self.sku = sku
            self.originCountry = originCountry
            self.midCode = midCode
            self.hsCode = hsCode
            self.material = material
            self.requiresShipping = requiresShipping
            self.weight = weight
            self.length = length
            self.height = height
            self.width = width
            self.locationLevels = locationLevels
            self.and = and
            self.or = or
            self.withDeleted = withDeleted
        }
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var sku: String?
        public var hsCode: String?
        public var weight: Double?
        public var length: Double?
        public var height: Double?
        public var width: Double?
        public var originCountry: String?
        public var midCode: String?
        public var material: String?
        public var title: String?
        public var description: String?
        public var requiresShipping: Bool?
        public var thumbnail: String?
        public var metadata: JSON?
        public var locationLevels: [Medusa.AdminBatchCreateInventoryItemLocationLevels]?
        public var unitOfMeasure: String?

        public init(
            sku: String? = nil,
            hsCode: String? = nil,
            weight: Double? = nil,
            length: Double? = nil,
            height: Double? = nil,
            width: Double? = nil,
            originCountry: String? = nil,
            midCode: String? = nil,
            material: String? = nil,
            title: String? = nil,
            description: String? = nil,
            requiresShipping: Bool? = nil,
            thumbnail: String? = nil,
            metadata: JSON? = nil,
            locationLevels: [Medusa.AdminBatchCreateInventoryItemLocationLevels]? = nil,
            unitOfMeasure: String? = nil
        ) {
            self.sku = sku
            self.hsCode = hsCode
            self.weight = weight
            self.length = length
            self.height = height
            self.width = width
            self.originCountry = originCountry
            self.midCode = midCode
            self.material = material
            self.title = title
            self.description = description
            self.requiresShipping = requiresShipping
            self.thumbnail = thumbnail
            self.metadata = metadata
            self.locationLevels = locationLevels
            self.unitOfMeasure = unitOfMeasure
        }
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var sku: String?
        public var hsCode: String?
        public var weight: Double?
        public var length: Double?
        public var height: Double?
        public var width: Double?
        public var originCountry: String?
        public var midCode: String?
        public var material: String?
        public var title: String?
        public var description: String?
        public var requiresShipping: Bool?
        public var thumbnail: String?
        public var metadata: JSON?
        public var unitOfMeasure: String?

        public init(
            sku: String? = nil,
            hsCode: String? = nil,
            weight: Double? = nil,
            length: Double? = nil,
            height: Double? = nil,
            width: Double? = nil,
            originCountry: String? = nil,
            midCode: String? = nil,
            material: String? = nil,
            title: String? = nil,
            description: String? = nil,
            requiresShipping: Bool? = nil,
            thumbnail: String? = nil,
            metadata: JSON? = nil,
            unitOfMeasure: String? = nil
        ) {
            self.sku = sku
            self.hsCode = hsCode
            self.weight = weight
            self.length = length
            self.height = height
            self.width = width
            self.originCountry = originCountry
            self.midCode = midCode
            self.material = material
            self.title = title
            self.description = description
            self.requiresShipping = requiresShipping
            self.thumbnail = thumbnail
            self.metadata = metadata
            self.unitOfMeasure = unitOfMeasure
        }
    }
}

extension MedusaContracts2.Admin.InventoryItems {
    public enum Reply {}
}

extension MedusaContracts2.Admin.InventoryItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var inventoryItems: [Medusa.AdminInventoryItem]

        public init(limit: Double, offset: Double, count: Double, inventoryItems: [Medusa.AdminInventoryItem]) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.inventoryItems = inventoryItems
        }
    }
}

extension MedusaContracts2.Admin.InventoryItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool

        public init(id: String, object: String, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Id {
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

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Sku {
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

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.OriginCountry {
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

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.MidCode {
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

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.HsCode {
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

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Material {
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

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Weight.WeightValue.Eq {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Double.fields, node) { return .number(value) }
                if let value = Medusa.read(Form.Repeated(Double.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(Double.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Weight.WeightValue.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Double.fields, node) { return .number(value) }
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .not(value) }
                if let value = Medusa.read(Form.Repeated(Double.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .not(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(Double.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Weight.WeightValue {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case number(Double)
        case list([Double])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Weight.WeightValue {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case number(Double)
        case not([String: String])
        case list([Double])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Weight {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Double.fields, node) { return .number(value) }
                if let value = Medusa.read(MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Weight.WeightValue.fields, node) { return .weight(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .weight(let value): try MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Weight.WeightValue.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Weight {
    @Form(keys: .snake, arrays: .repeated)
    public struct WeightValue: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Weight.WeightValue.Eq?
        @Named("$ne")
        public var ne: Double?
        @Named("$in")
        public var `in`: [Double]?
        @Named("$nin")
        public var nin: [Double]?
        @Named("$not")
        public var not: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Weight.WeightValue.Not?
        @Named("$gt")
        public var gt: Double?
        @Named("$gte")
        public var gte: Double?
        @Named("$lt")
        public var lt: Double?
        @Named("$lte")
        public var lte: Double?
        @Named("$like")
        public var like: Double?
        @Named("$re")
        public var re: Double?
        @Named("$ilike")
        public var ilike: Double?
        @Named("$fulltext")
        public var fulltext: Double?
        @Named("$overlap")
        public var overlap: [Double]?
        @Named("$contains")
        public var contains: [Double]?
        @Named("$contained")
        public var contained: [Double]?
        @Named("$exists")
        public var exists: Bool?

        public init(
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            eq: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Weight.WeightValue.Eq? = nil,
            ne: Double? = nil,
            in: [Double]? = nil,
            nin: [Double]? = nil,
            not: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Weight.WeightValue.Not? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            like: Double? = nil,
            re: Double? = nil,
            ilike: Double? = nil,
            fulltext: Double? = nil,
            overlap: [Double]? = nil,
            contains: [Double]? = nil,
            contained: [Double]? = nil,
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

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Length.LengthValue.Eq {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Double.fields, node) { return .number(value) }
                if let value = Medusa.read(Form.Repeated(Double.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(Double.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Length.LengthValue.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Double.fields, node) { return .number(value) }
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .not(value) }
                if let value = Medusa.read(Form.Repeated(Double.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .not(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(Double.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Length.LengthValue {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case number(Double)
        case list([Double])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Length.LengthValue {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case number(Double)
        case not([String: String])
        case list([Double])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Length {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Double.fields, node) { return .number(value) }
                if let value = Medusa.read(MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Length.LengthValue.fields, node) { return .length(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .length(let value): try MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Length.LengthValue.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Length {
    @Form(keys: .snake, arrays: .repeated)
    public struct LengthValue: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Length.LengthValue.Eq?
        @Named("$ne")
        public var ne: Double?
        @Named("$in")
        public var `in`: [Double]?
        @Named("$nin")
        public var nin: [Double]?
        @Named("$not")
        public var not: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Length.LengthValue.Not?
        @Named("$gt")
        public var gt: Double?
        @Named("$gte")
        public var gte: Double?
        @Named("$lt")
        public var lt: Double?
        @Named("$lte")
        public var lte: Double?
        @Named("$like")
        public var like: Double?
        @Named("$re")
        public var re: Double?
        @Named("$ilike")
        public var ilike: Double?
        @Named("$fulltext")
        public var fulltext: Double?
        @Named("$overlap")
        public var overlap: [Double]?
        @Named("$contains")
        public var contains: [Double]?
        @Named("$contained")
        public var contained: [Double]?
        @Named("$exists")
        public var exists: Bool?

        public init(
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            eq: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Length.LengthValue.Eq? = nil,
            ne: Double? = nil,
            in: [Double]? = nil,
            nin: [Double]? = nil,
            not: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Length.LengthValue.Not? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            like: Double? = nil,
            re: Double? = nil,
            ilike: Double? = nil,
            fulltext: Double? = nil,
            overlap: [Double]? = nil,
            contains: [Double]? = nil,
            contained: [Double]? = nil,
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

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Height.HeightValue.Eq {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Double.fields, node) { return .number(value) }
                if let value = Medusa.read(Form.Repeated(Double.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(Double.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Height.HeightValue.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Double.fields, node) { return .number(value) }
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .not(value) }
                if let value = Medusa.read(Form.Repeated(Double.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .not(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(Double.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Height.HeightValue {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case number(Double)
        case list([Double])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Height.HeightValue {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case number(Double)
        case not([String: String])
        case list([Double])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Height {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Double.fields, node) { return .number(value) }
                if let value = Medusa.read(MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Height.HeightValue.fields, node) { return .height(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .height(let value): try MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Height.HeightValue.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Height {
    @Form(keys: .snake, arrays: .repeated)
    public struct HeightValue: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Height.HeightValue.Eq?
        @Named("$ne")
        public var ne: Double?
        @Named("$in")
        public var `in`: [Double]?
        @Named("$nin")
        public var nin: [Double]?
        @Named("$not")
        public var not: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Height.HeightValue.Not?
        @Named("$gt")
        public var gt: Double?
        @Named("$gte")
        public var gte: Double?
        @Named("$lt")
        public var lt: Double?
        @Named("$lte")
        public var lte: Double?
        @Named("$like")
        public var like: Double?
        @Named("$re")
        public var re: Double?
        @Named("$ilike")
        public var ilike: Double?
        @Named("$fulltext")
        public var fulltext: Double?
        @Named("$overlap")
        public var overlap: [Double]?
        @Named("$contains")
        public var contains: [Double]?
        @Named("$contained")
        public var contained: [Double]?
        @Named("$exists")
        public var exists: Bool?

        public init(
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            eq: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Height.HeightValue.Eq? = nil,
            ne: Double? = nil,
            in: [Double]? = nil,
            nin: [Double]? = nil,
            not: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Height.HeightValue.Not? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            like: Double? = nil,
            re: Double? = nil,
            ilike: Double? = nil,
            fulltext: Double? = nil,
            overlap: [Double]? = nil,
            contains: [Double]? = nil,
            contained: [Double]? = nil,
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

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Width.WidthValue.Eq {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Double.fields, node) { return .number(value) }
                if let value = Medusa.read(Form.Repeated(Double.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(Double.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Width.WidthValue.Not {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Double.fields, node) { return .number(value) }
                if let value = Medusa.read(Form.Dictionary(String.fields), node) { return .not(value) }
                if let value = Medusa.read(Form.Repeated(Double.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .not(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .list(let value): try Form.Repeated(Double.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Width.WidthValue {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case number(Double)
        case list([Double])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Width.WidthValue {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case number(Double)
        case not([String: String])
        case list([Double])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Width {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Double.fields, node) { return .number(value) }
                if let value = Medusa.read(MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Width.WidthValue.fields, node) { return .width(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .width(let value): try MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Width.WidthValue.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Width {
    @Form(keys: .snake, arrays: .repeated)
    public struct WidthValue: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Width.WidthValue.Eq?
        @Named("$ne")
        public var ne: Double?
        @Named("$in")
        public var `in`: [Double]?
        @Named("$nin")
        public var nin: [Double]?
        @Named("$not")
        public var not: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Width.WidthValue.Not?
        @Named("$gt")
        public var gt: Double?
        @Named("$gte")
        public var gte: Double?
        @Named("$lt")
        public var lt: Double?
        @Named("$lte")
        public var lte: Double?
        @Named("$like")
        public var like: Double?
        @Named("$re")
        public var re: Double?
        @Named("$ilike")
        public var ilike: Double?
        @Named("$fulltext")
        public var fulltext: Double?
        @Named("$overlap")
        public var overlap: [Double]?
        @Named("$contains")
        public var contains: [Double]?
        @Named("$contained")
        public var contained: [Double]?
        @Named("$exists")
        public var exists: Bool?

        public init(
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil,
            eq: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Width.WidthValue.Eq? = nil,
            ne: Double? = nil,
            in: [Double]? = nil,
            nin: [Double]? = nil,
            not: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Width.WidthValue.Not? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            like: Double? = nil,
            re: Double? = nil,
            ilike: Double? = nil,
            fulltext: Double? = nil,
            overlap: [Double]? = nil,
            contains: [Double]? = nil,
            contained: [Double]? = nil,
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

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.LocationLevels.LocationId {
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

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery.LocationLevels {
    public indirect enum LocationId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery {
    public indirect enum Sku: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery {
    public indirect enum OriginCountry: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery {
    public indirect enum MidCode: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery {
    public indirect enum HsCode: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery {
    public indirect enum Material: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery {
    public indirect enum Weight: Hashable, Sendable, Form.Coded {
        case number(Double)
        case weight(MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Weight.WeightValue)
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery {
    public indirect enum Length: Hashable, Sendable, Form.Coded {
        case number(Double)
        case length(MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Length.LengthValue)
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery {
    public indirect enum Height: Hashable, Sendable, Form.Coded {
        case number(Double)
        case height(MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Height.HeightValue)
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery {
    public indirect enum Width: Hashable, Sendable, Form.Coded {
        case number(Double)
        case width(MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Width.WidthValue)
    }
}

extension MedusaContracts2.Admin.InventoryItems.Request.ListQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct LocationLevels: Hashable, Sendable, Form.Coded {
        public var locationId: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.LocationLevels.LocationId?

        public init(locationId: MedusaContracts2.Admin.InventoryItems.Request.ListQuery.LocationLevels.LocationId? = nil) {
            self.locationId = locationId
        }
    }
}
