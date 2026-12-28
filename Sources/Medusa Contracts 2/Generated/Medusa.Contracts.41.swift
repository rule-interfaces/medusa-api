public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1

extension MedusaContracts2.Admin.InventoryItems.LocationLevels {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: MedusaContracts2.Admin.InventoryItems.LocationLevels.Batch.Request.CreateRequest
            ) async throws(Medusa.Failure) -> Medusa.AdminBatchInventoryItemsLocationLevelsResponse
            func create(id: String, _ request: MedusaContracts2.Admin.InventoryItems.LocationLevels.Batch.Request.CreateId) async throws(Medusa.Failure)
        }
    }
}

extension MedusaContracts2.Admin.InventoryItems.LocationLevels.Batch: HTTP.Interface {}

extension MedusaContracts2.Admin.InventoryItems.LocationLevels.Batch.CreateRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/inventory-items/location-levels/batch"
        HTTP.Body.json(MedusaContracts2.Admin.InventoryItems.LocationLevels.Batch.Request.CreateRequest.self)
    }
}

extension MedusaContracts2.Admin.InventoryItems.LocationLevels.Batch.CreateId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/inventory-items"
        \.id
        "location-levels/batch"
        HTTP.Body.json(MedusaContracts2.Admin.InventoryItems.LocationLevels.Batch.Request.CreateId.self)
    }
}

extension MedusaContracts2.Admin.InventoryItems.LocationLevels.Batch {
    public enum Request {}
}

extension MedusaContracts2.Admin.InventoryItems.LocationLevels.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRequest: Hashable, Sendable, JSON.Coded {
        public var create: [Medusa.AdminBatchCreateInventoryItemsLocationLevels]?
        public var update: [Medusa.AdminBatchUpdateInventoryItemsLocationLevels]?
        public var delete: [String]?
        public var force: Bool?

        public init(
            create: [Medusa.AdminBatchCreateInventoryItemsLocationLevels]? = nil,
            update: [Medusa.AdminBatchUpdateInventoryItemsLocationLevels]? = nil,
            delete: [String]? = nil,
            force: Bool? = nil
        ) {
            self.create = create
            self.update = update
            self.delete = delete
            self.force = force
        }
    }
}

extension MedusaContracts2.Admin.InventoryItems.LocationLevels.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateId: Hashable, Sendable, JSON.Coded {
        public var create: [Medusa.AdminBatchCreateInventoryItemLocationLevels]?
        public var update: [Medusa.AdminBatchUpdateInventoryItemLocationLevels]?
        public var delete: [String]?
        public var force: Bool?

        public init(
            create: [Medusa.AdminBatchCreateInventoryItemLocationLevels]? = nil,
            update: [Medusa.AdminBatchUpdateInventoryItemLocationLevels]? = nil,
            delete: [String]? = nil,
            force: Bool? = nil
        ) {
            self.create = create
            self.update = update
            self.delete = delete
            self.force = force
        }
    }
}
