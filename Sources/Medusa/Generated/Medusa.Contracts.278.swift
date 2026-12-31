public import Medusa_Contracts_4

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
    public func create(fields: String? = nil, items: [MedusaContracts4.Admin.Returns.ReceiveItems.Request.Create.Items]? = nil) async throws(Medusa.Failure) -> Medusa.AdminReturnPreviewResponse {
        try await self.contract.admin.returns.receiveItems.create(
            id: self.id,
            MedusaContracts4.Admin.Returns.ReceiveItems.Request.CreateQuery(fields: fields),
            MedusaContracts4.Admin.Returns.ReceiveItems.Request.Create(items: items)
        )
    }
}
