public import Medusa_Contracts_4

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
    public func create(fields: String? = nil, noNotification: Bool? = nil) async throws(Medusa.Failure) -> Medusa.AdminReturnPreviewResponse {
        try await self.contract.admin.returns.request.create(
            id: self.id,
            MedusaContracts4.Admin.Returns.Request.Request.CreateQuery(fields: fields),
            MedusaContracts4.Admin.Returns.Request.Request.Create(noNotification: noNotification)
        )
    }

    public func delete() async throws(Medusa.Failure) -> MedusaContracts4.Admin.Returns.Request.Reply.Delete { try await self.contract.admin.returns.request.delete(id: self.id) }
}
