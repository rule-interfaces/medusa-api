public import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin.Exchange.Outbound {
    public struct Items: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Exchange.Outbound {
    public var items: Medusa.Path.Admin.Exchange.Outbound.Items { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Exchange.Outbound.Items {
    public func create(
        _ query: MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.CreateQuery,
        _ request: MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminExchangePreviewResponse {
        try await self.contract.admin.exchanges.outbound.items.create(id: self.id, query, request)
    }
}
