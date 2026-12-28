public import Medusa_Contracts_4
public import Medusa_Types

extension Medusa.Path.Admin.Return {
    public struct Request: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Return {
    public var request: Medusa.Path.Admin.Return.Request { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Return.Request {
    public func create(
        _ query: MedusaContracts4.Admin.Returns.Request.Request.CreateQuery,
        _ request: MedusaContracts4.Admin.Returns.Request.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminReturnPreviewResponse {
        try await self.contract.admin.returns.request.create(id: self.id, query, request)
    }

    public func delete() async throws(Medusa.Failure) -> MedusaContracts4.Admin.Returns.Request.Reply.Delete { try await self.contract.admin.returns.request.delete(id: self.id) }
}
