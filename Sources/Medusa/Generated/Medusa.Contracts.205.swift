public import Medusa_Contracts_2
public import Medusa_Types_2

extension Medusa.Path.Admin.InventoryItem {
    public struct LocationLevels: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.InventoryItem {
    public var locationLevels: Medusa.Path.Admin.InventoryItem.LocationLevels { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.InventoryItem.LocationLevels {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        withDeleted: Bool? = nil,
        locationId: MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.ListQuery.LocationId? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts2.Admin.InventoryItems.LocationLevels.Reply.List {
        try await self.contract.admin.inventoryItems.locationLevels.list(
            id: self.id,
            MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.ListQuery(fields: fields, offset: offset, limit: limit, order: order, withDeleted: withDeleted, locationId: locationId)
        )
    }

    public func create(locationId: String, fields: String? = nil, stockedQuantity: Double? = nil, incomingQuantity: Double? = nil) async throws(Medusa.Failure) -> Medusa.AdminInventoryItemResponse {
        try await self.contract.admin.inventoryItems.locationLevels.create(
            id: self.id,
            MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.CreateQuery(fields: fields),
            MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.Create(locationId: locationId, stockedQuantity: stockedQuantity, incomingQuantity: incomingQuantity)
        )
    }
}
