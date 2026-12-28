public import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct InventoryItem: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func inventoryItem(_ id: String) -> Medusa.Path.Admin.InventoryItem { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.InventoryItem {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminInventoryItemResponse {
        try await self.contract.admin.inventoryItems.get(id: self.id, MedusaContracts2.Admin.InventoryItems.Request.GetQuery(fields: fields))
    }

    public func update(
        _ query: MedusaContracts2.Admin.InventoryItems.Request.UpdateQuery,
        _ request: MedusaContracts2.Admin.InventoryItems.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminInventoryItemResponse {
        try await self.contract.admin.inventoryItems.update(id: self.id, query, request)
    }

    public func delete() async throws(Medusa.Failure) -> MedusaContracts2.Admin.InventoryItems.Reply.Delete { try await self.contract.admin.inventoryItems.delete(id: self.id) }
}
