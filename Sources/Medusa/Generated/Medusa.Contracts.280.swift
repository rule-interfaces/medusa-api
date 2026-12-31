import Medusa_Contracts_4
public import Medusa_Types
public import Medusa_Types_1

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
    public func create(items: [Medusa.AdminAddReturnItem], fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminReturnPreviewResponse {
        try await self.contract.admin.returns.requestItems.create(
            id: self.id,
            MedusaContracts4.Admin.Returns.RequestItems.Request.CreateQuery(fields: fields),
            MedusaContracts4.Admin.Returns.RequestItems.Request.Create(items: items)
        )
    }
}
