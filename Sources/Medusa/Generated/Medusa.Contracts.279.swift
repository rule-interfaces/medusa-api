public import Medusa_Contracts_4
public import Medusa_Types

extension Medusa.Path.Admin.Return {
    public struct ReceiveItems: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Return {
    public var receiveItems: Medusa.Path.Admin.Return.ReceiveItems { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Return.ReceiveItems {
    public func create(
        _ query: MedusaContracts4.Admin.Returns.ReceiveItems.Request.CreateQuery,
        _ request: MedusaContracts4.Admin.Returns.ReceiveItems.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminReturnPreviewResponse {
        try await self.contract.admin.returns.receiveItems.create(id: self.id, query, request)
    }
}
