public import Medusa_Contracts_4
public import Medusa_Types

extension Medusa.Path.Admin.Return.Receive {
    public struct Confirm: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Return.Receive {
    public var confirm: Medusa.Path.Admin.Return.Receive.Confirm { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Return.Receive.Confirm {
    public func create(
        _ query: MedusaContracts4.Admin.Returns.Receive.Confirm.Request.CreateQuery,
        _ request: MedusaContracts4.Admin.Returns.Receive.Confirm.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminReturnPreviewResponse {
        try await self.contract.admin.returns.receive.confirm.create(id: self.id, query, request)
    }
}
