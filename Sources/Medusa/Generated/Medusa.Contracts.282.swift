public import Medusa_Contracts_4
public import Medusa_Types

extension Medusa.Path.Admin.Return {
    public struct ShippingMethod: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Return {
    public var shippingMethod: Medusa.Path.Admin.Return.ShippingMethod { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Return.ShippingMethod {
    public func create(
        _ query: MedusaContracts4.Admin.Returns.ShippingMethod.Request.CreateQuery,
        _ request: MedusaContracts4.Admin.Returns.ShippingMethod.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminReturnPreviewResponse {
        try await self.contract.admin.returns.shippingMethod.create(id: self.id, query, request)
    }
}
