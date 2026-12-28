public import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin.Exchange.Outbound {
    public struct ShippingMethod: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Exchange.Outbound {
    public var shippingMethod: Medusa.Path.Admin.Exchange.Outbound.ShippingMethod { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Exchange.Outbound.ShippingMethod {
    public func create(
        _ query: MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request.CreateQuery,
        _ request: MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminExchangePreviewResponse {
        try await self.contract.admin.exchanges.outbound.shippingMethod.create(id: self.id, query, request)
    }
}
