public import Medusa_Contracts_4

extension Medusa.Path.Admin.Return {
    public struct DismissItems: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Return {
    public var dismissItems: Medusa.Path.Admin.Return.DismissItems { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Return.DismissItems {
    public func create(fields: String? = nil, items: [MedusaContracts4.Admin.Returns.DismissItems.Request.Create.Items]? = nil) async throws(Medusa.Failure) -> Medusa.AdminReturnPreviewResponse {
        try await self.contract.admin.returns.dismissItems.create(
            id: self.id,
            MedusaContracts4.Admin.Returns.DismissItems.Request.CreateQuery(fields: fields),
            MedusaContracts4.Admin.Returns.DismissItems.Request.Create(items: items)
        )
    }
}
