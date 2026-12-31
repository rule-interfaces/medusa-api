import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.InventoryItem.LocationLevels {
    public struct Batch: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.InventoryItem.LocationLevels {
    public var batch: Medusa.Path.Admin.InventoryItem.LocationLevels.Batch { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.InventoryItem.LocationLevels.Batch {
    public func create(
        create: [Medusa.AdminBatchCreateInventoryItemLocationLevels]? = nil,
        update: [Medusa.AdminBatchUpdateInventoryItemLocationLevels]? = nil,
        delete: [String]? = nil,
        force: Bool? = nil
    ) async throws(Medusa.Failure) {
        try await self.contract.admin.inventoryItems.locationLevels.batch.create(
            id: self.id,
            MedusaContracts2.Admin.InventoryItems.LocationLevels.Batch.Request.CreateId(create: create, update: update, delete: delete, force: force)
        )
    }
}
