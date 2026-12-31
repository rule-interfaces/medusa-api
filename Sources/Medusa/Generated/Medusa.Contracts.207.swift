public import Medusa_Contracts_2
public import Medusa_Types_2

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
    public func update(fields: String? = nil, stockedQuantity: Double? = nil, incomingQuantity: Double? = nil) async throws(Medusa.Failure) -> Medusa.AdminInventoryItemResponse {
        try await self.contract.admin.inventoryItems.locationLevels.update(
            id: self.id,
            locationId: self.locationId,
            MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.UpdateQuery(fields: fields),
            MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.Update(stockedQuantity: stockedQuantity, incomingQuantity: incomingQuantity)
        )
    }

    public func delete(fields: String? = nil) async throws(Medusa.Failure) -> MedusaContracts2.Admin.InventoryItems.LocationLevels.Reply.Delete {
        try await self.contract.admin.inventoryItems.locationLevels.delete(
            id: self.id,
            locationId: self.locationId,
            MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.DeleteQuery(fields: fields)
        )
    }
}
