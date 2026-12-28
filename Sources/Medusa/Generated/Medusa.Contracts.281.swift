public import Medusa_Contracts_4
public import Medusa_Types

extension Medusa.Path.Admin.Return {
    public struct RequestItems: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Return {
    public var requestItems: Medusa.Path.Admin.Return.RequestItems { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Return.RequestItems {
    public func create(
        _ query: MedusaContracts4.Admin.Returns.RequestItems.Request.CreateQuery,
        _ request: MedusaContracts4.Admin.Returns.RequestItems.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminReturnPreviewResponse {
        try await self.contract.admin.returns.requestItems.create(id: self.id, query, request)
    }
}
