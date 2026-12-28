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

extension MedusaContracts2.Admin.InventoryItems {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func create(_ query: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery) async throws(Medusa.Failure) -> Medusa.AdminExportInventoryItemResponse
        }
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export: HTTP.Interface {}

extension MedusaContracts2.Admin.InventoryItems.Export.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/inventory-items/export"
        HTTP.Query.form(MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.self)
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export {
    public enum Request {}
}

extension MedusaContracts2.Admin.InventoryItems.Export.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var id: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Id?
        public var q: String?
        public var sku: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Sku?
        public var originCountry: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.OriginCountry?
        public var midCode: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.MidCode?
        public var hsCode: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.HsCode?
        public var material: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Material?
        public var requiresShipping: Bool?
        public var weight: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Weight?
        public var length: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Length?
        public var height: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Height?
        public var width: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Width?
        public var locationLevels: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.LocationLevels?
        public var limit: Double?
        public var offset: Double?
        public var order: String?
        public var withDeleted: Bool?
        public var fields: String?
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?

        public init(
            id: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Id? = nil,
            q: String? = nil,
            sku: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Sku? = nil,
            originCountry: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.OriginCountry? = nil,
            midCode: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.MidCode? = nil,
            hsCode: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.HsCode? = nil,
            material: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Material? = nil,
            requiresShipping: Bool? = nil,
            weight: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Weight? = nil,
            length: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Length? = nil,
            height: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Height? = nil,
            width: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Width? = nil,
            locationLevels: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.LocationLevels? = nil,
            limit: Double? = nil,
            offset: Double? = nil,
            order: String? = nil,
            withDeleted: Bool? = nil,
            fields: String? = nil,
            and: [[String: String]]? = nil,
            or: [[String: String]]? = nil
        ) {
            self.id = id
            self.q = q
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
            self.limit = limit
            self.offset = offset
            self.order = order
            self.withDeleted = withDeleted
            self.fields = fields
            self.and = and
            self.or = or
        }
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Id {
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

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Sku {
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

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.OriginCountry {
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

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.MidCode {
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

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.HsCode {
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

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Material {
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

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Weight.WeightValue.Eq {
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

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Weight.WeightValue.Not {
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

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Weight.WeightValue {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case number(Double)
        case list([Double])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Weight.WeightValue {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case number(Double)
        case not([String: String])
        case list([Double])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Weight {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Double.fields, node) { return .number(value) }
                if let value = Medusa.read(MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Weight.WeightValue.fields, node) { return .weight(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .weight(let value): try MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Weight.WeightValue.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Weight {
    @Form(keys: .snake, arrays: .repeated)
    public struct WeightValue: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Weight.WeightValue.Eq?
        @Named("$ne")
        public var ne: Double?
        @Named("$in")
        public var `in`: [Double]?
        @Named("$nin")
        public var nin: [Double]?
        @Named("$not")
        public var not: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Weight.WeightValue.Not?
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
            eq: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Weight.WeightValue.Eq? = nil,
            ne: Double? = nil,
            in: [Double]? = nil,
            nin: [Double]? = nil,
            not: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Weight.WeightValue.Not? = nil,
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

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Length.LengthValue.Eq {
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

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Length.LengthValue.Not {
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

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Length.LengthValue {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case number(Double)
        case list([Double])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Length.LengthValue {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case number(Double)
        case not([String: String])
        case list([Double])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Length {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Double.fields, node) { return .number(value) }
                if let value = Medusa.read(MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Length.LengthValue.fields, node) { return .length(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .length(let value): try MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Length.LengthValue.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Length {
    @Form(keys: .snake, arrays: .repeated)
    public struct LengthValue: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Length.LengthValue.Eq?
        @Named("$ne")
        public var ne: Double?
        @Named("$in")
        public var `in`: [Double]?
        @Named("$nin")
        public var nin: [Double]?
        @Named("$not")
        public var not: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Length.LengthValue.Not?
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
            eq: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Length.LengthValue.Eq? = nil,
            ne: Double? = nil,
            in: [Double]? = nil,
            nin: [Double]? = nil,
            not: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Length.LengthValue.Not? = nil,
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

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Height.HeightValue.Eq {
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

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Height.HeightValue.Not {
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

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Height.HeightValue {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case number(Double)
        case list([Double])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Height.HeightValue {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case number(Double)
        case not([String: String])
        case list([Double])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Height {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Double.fields, node) { return .number(value) }
                if let value = Medusa.read(MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Height.HeightValue.fields, node) { return .height(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .height(let value): try MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Height.HeightValue.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Height {
    @Form(keys: .snake, arrays: .repeated)
    public struct HeightValue: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Height.HeightValue.Eq?
        @Named("$ne")
        public var ne: Double?
        @Named("$in")
        public var `in`: [Double]?
        @Named("$nin")
        public var nin: [Double]?
        @Named("$not")
        public var not: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Height.HeightValue.Not?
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
            eq: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Height.HeightValue.Eq? = nil,
            ne: Double? = nil,
            in: [Double]? = nil,
            nin: [Double]? = nil,
            not: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Height.HeightValue.Not? = nil,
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

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Width.WidthValue.Eq {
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

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Width.WidthValue.Not {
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

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Width.WidthValue {
    public indirect enum Eq: Hashable, Sendable, Form.Coded {
        case number(Double)
        case list([Double])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Width.WidthValue {
    public indirect enum Not: Hashable, Sendable, Form.Coded {
        case number(Double)
        case not([String: String])
        case list([Double])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Width {
    public static var fields: Medusa.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Medusa.read(Double.fields, node) { return .number(value) }
                if let value = Medusa.read(MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Width.WidthValue.fields, node) { return .width(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .width(let value): try MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Width.WidthValue.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Width {
    @Form(keys: .snake, arrays: .repeated)
    public struct WidthValue: Hashable, Sendable, Form.Coded {
        @Named("$and")
        public var and: [[String: String]]?
        @Named("$or")
        public var or: [[String: String]]?
        @Named("$eq")
        public var eq: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Width.WidthValue.Eq?
        @Named("$ne")
        public var ne: Double?
        @Named("$in")
        public var `in`: [Double]?
        @Named("$nin")
        public var nin: [Double]?
        @Named("$not")
        public var not: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Width.WidthValue.Not?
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
            eq: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Width.WidthValue.Eq? = nil,
            ne: Double? = nil,
            in: [Double]? = nil,
            nin: [Double]? = nil,
            not: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Width.WidthValue.Not? = nil,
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

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.LocationLevels.LocationId {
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

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.LocationLevels {
    public indirect enum LocationId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery {
    public indirect enum Id: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery {
    public indirect enum Sku: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery {
    public indirect enum OriginCountry: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery {
    public indirect enum MidCode: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery {
    public indirect enum HsCode: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery {
    public indirect enum Material: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery {
    public indirect enum Weight: Hashable, Sendable, Form.Coded {
        case number(Double)
        case weight(MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Weight.WeightValue)
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery {
    public indirect enum Length: Hashable, Sendable, Form.Coded {
        case number(Double)
        case length(MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Length.LengthValue)
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery {
    public indirect enum Height: Hashable, Sendable, Form.Coded {
        case number(Double)
        case height(MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Height.HeightValue)
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery {
    public indirect enum Width: Hashable, Sendable, Form.Coded {
        case number(Double)
        case width(MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Width.WidthValue)
    }
}

extension MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct LocationLevels: Hashable, Sendable, Form.Coded {
        public var locationId: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.LocationLevels.LocationId?

        public init(locationId: MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.LocationLevels.LocationId? = nil) {
            self.locationId = locationId
        }
    }
}
