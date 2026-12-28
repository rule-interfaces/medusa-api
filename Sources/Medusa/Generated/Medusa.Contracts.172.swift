public import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct DraftOrder: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func draftOrder(_ id: String) -> Medusa.Path.Admin.DraftOrder { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.DraftOrder {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminDraftOrderResponse {
        try await self.contract.admin.draftOrders.get(id: self.id, MedusaContracts2.Admin.DraftOrders.Request.GetQuery(fields: fields))
    }

    public func update(
        _ query: MedusaContracts2.Admin.DraftOrders.Request.UpdateQuery,
        _ request: MedusaContracts2.Admin.DraftOrders.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminDraftOrderResponse {
        try await self.contract.admin.draftOrders.update(id: self.id, query, request)
    }

    public func delete() async throws(Medusa.Failure) { try await self.contract.admin.draftOrders.delete(id: self.id) }

    public func convertToOrder(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.draftOrders.convertToOrder(id: self.id, MedusaContracts2.Admin.DraftOrders.Request.ConvertToOrder(fields: fields))
    }
}
