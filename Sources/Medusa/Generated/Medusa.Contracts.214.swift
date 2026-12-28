public import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct OrderChange: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func orderChange(_ id: String) -> Medusa.Path.Admin.OrderChange { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.OrderChange {
    public func update(
        _ query: MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery,
        _ request: MedusaContracts2.Admin.OrderChanges.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminOrderChangeResponse {
        try await self.contract.admin.orderChanges.update(id: self.id, query, request)
    }
}
