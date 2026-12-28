public import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin.InventoryItem {
    public struct LocationLevel: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let locationId: String
    }
}

extension Medusa.Path.Admin.InventoryItem {
    public func locationLevel(_ locationId: String) -> Medusa.Path.Admin.InventoryItem.LocationLevel { .init(contract: contract, id: id, locationId: locationId) }
}

extension Medusa.Path.Admin.InventoryItem.LocationLevel {
    public func update(
        _ query: MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.UpdateQuery,
        _ request: MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminInventoryItemResponse {
        try await self.contract.admin.inventoryItems.locationLevels.update(id: self.id, locationId: self.locationId, query, request)
    }

    public func delete(fields: String? = nil) async throws(Medusa.Failure) -> MedusaContracts2.Admin.InventoryItems.LocationLevels.Reply.Delete {
        try await self.contract.admin.inventoryItems.locationLevels.delete(
            id: self.id,
            locationId: self.locationId,
            MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.DeleteQuery(fields: fields)
        )
    }
}
