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

extension MedusaContracts2.Admin.InventoryItems {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LocationLevels: LocationLevels.Interface, Sendable {
        public protocol Interface {
            var batch: MedusaContracts2.Admin.InventoryItems.LocationLevels.Batch { get }
            func list(
                id: String,
                _ query: MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.ListQuery
            ) async throws(Medusa.Failure) -> MedusaContracts2.Admin.InventoryItems.LocationLevels.Reply.List
            func create(
                id: String,
                _ query: MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.CreateQuery,
                _ request: MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminInventoryItemResponse
            func update(
                id: String,
                locationId: String,
                _ query: MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.UpdateQuery,
                _ request: MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.Update
            ) async throws(Medusa.Failure) -> Medusa.AdminInventoryItemResponse
            func delete(
                id: String,
                locationId: String,
                _ query: MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.DeleteQuery
            ) async throws(Medusa.Failure) -> MedusaContracts2.Admin.InventoryItems.LocationLevels.Reply.Delete
        }
    }
}

extension MedusaContracts2.Admin.InventoryItems.LocationLevels: HTTP.Interface {}

extension MedusaContracts2.Admin.InventoryItems.LocationLevels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/inventory-items"
        \.id
        "location-levels"
        HTTP.Query.form(MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.ListQuery.self)
    }
}

extension MedusaContracts2.Admin.InventoryItems.LocationLevels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/inventory-items"
        \.id
        "location-levels"
        HTTP.Query.form(MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.Create.self)
    }
}

extension MedusaContracts2.Admin.InventoryItems.LocationLevels.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("admin/inventory-items/{}/location-levels/batch")
        "admin/inventory-items"
        \.id
        "location-levels"
        \.locationId
        HTTP.Query.form(MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.UpdateQuery.self)
        HTTP.Body.json(MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.Update.self)
    }
}

extension MedusaContracts2.Admin.InventoryItems.LocationLevels.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/inventory-items"
        \.id
        "location-levels"
        \.locationId
        HTTP.Query.form(MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.DeleteQuery.self)
    }
}

extension MedusaContracts2.Admin.InventoryItems.LocationLevels {
    public enum Request {}
}

extension MedusaContracts2.Admin.InventoryItems.LocationLevels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var offset: Double?
        public var limit: Double?
        public var order: String?
        public var withDeleted: Bool?
        public var locationId: MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.ListQuery.LocationId?

        public init(
            fields: String? = nil,
            offset: Double? = nil,
            limit: Double? = nil,
            order: String? = nil,
            withDeleted: Bool? = nil,
            locationId: MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.ListQuery.LocationId? = nil
        ) {
            self.fields = fields
            self.offset = offset
            self.limit = limit
            self.order = order
            self.withDeleted = withDeleted
            self.locationId = locationId
        }
    }
}

extension MedusaContracts2.Admin.InventoryItems.LocationLevels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts2.Admin.InventoryItems.LocationLevels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var locationId: String
        public var stockedQuantity: Double?
        public var incomingQuantity: Double?

        public init(locationId: String, stockedQuantity: Double? = nil, incomingQuantity: Double? = nil) {
            self.locationId = locationId
            self.stockedQuantity = stockedQuantity
            self.incomingQuantity = incomingQuantity
        }
    }
}

extension MedusaContracts2.Admin.InventoryItems.LocationLevels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts2.Admin.InventoryItems.LocationLevels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var stockedQuantity: Double?
        public var incomingQuantity: Double?

        public init(stockedQuantity: Double? = nil, incomingQuantity: Double? = nil) {
            self.stockedQuantity = stockedQuantity
            self.incomingQuantity = incomingQuantity
        }
    }
}

extension MedusaContracts2.Admin.InventoryItems.LocationLevels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts2.Admin.InventoryItems.LocationLevels {
    public enum Reply {}
}

extension MedusaContracts2.Admin.InventoryItems.LocationLevels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        public var offset: Double
        public var count: Double
        public var inventoryLevels: [Medusa.InventoryLevel]

        public init(limit: Double, offset: Double, count: Double, inventoryLevels: [Medusa.InventoryLevel]) {
            self.limit = limit
            self.offset = offset
            self.count = count
            self.inventoryLevels = inventoryLevels
        }
    }
}

extension MedusaContracts2.Admin.InventoryItems.LocationLevels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool
        public var parent: Medusa.AdminInventoryItem?

        public init(id: String, object: String, deleted: Bool, parent: Medusa.AdminInventoryItem? = nil) {
            self.id = id
            self.object = object
            self.deleted = deleted
            self.parent = parent
        }
    }
}

extension MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.ListQuery.LocationId {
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

extension MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.ListQuery {
    public indirect enum LocationId: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
