import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.InventoryItems.LocationLevels {
    public struct Batch: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.InventoryItems.LocationLevels {
    public var batch: Medusa.Path.Admin.InventoryItems.LocationLevels.Batch { .init(contract: contract) }
}

extension Medusa.Path.Admin.InventoryItems.LocationLevels.Batch {
    public func create(
        create: [Medusa.AdminBatchCreateInventoryItemsLocationLevels]? = nil,
        update: [Medusa.AdminBatchUpdateInventoryItemsLocationLevels]? = nil,
        delete: [String]? = nil,
        force: Bool? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminBatchInventoryItemsLocationLevelsResponse {
        try await self.contract.admin.inventoryItems.locationLevels.batch.create(
            MedusaContracts2.Admin.InventoryItems.LocationLevels.Batch.Request.CreateRequest(create: create, update: update, delete: delete, force: force)
        )
    }
}
