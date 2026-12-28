public import Medusa_Contracts_4
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct Return: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func `return`(_ id: String) -> Medusa.Path.Admin.Return { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Return {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminReturnResponse {
        try await self.contract.admin.returns.get(id: self.id, MedusaContracts4.Admin.Returns.RequestValues.GetQuery(fields: fields))
    }

    public func update(
        _ query: MedusaContracts4.Admin.Returns.RequestValues.UpdateQuery,
        _ request: MedusaContracts4.Admin.Returns.RequestValues.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminReturnPreviewResponse {
        try await self.contract.admin.returns.update(id: self.id, query, request)
    }

    public func cancel(noNotification: Bool? = nil) async throws(Medusa.Failure) -> Medusa.AdminReturnResponse {
        try await self.contract.admin.returns.cancel(id: self.id, MedusaContracts4.Admin.Returns.RequestValues.Cancel(noNotification: noNotification))
    }
}
