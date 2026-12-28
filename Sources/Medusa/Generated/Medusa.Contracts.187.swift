public import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin.Exchange.Inbound {
    public struct Items: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Exchange.Inbound {
    public var items: Medusa.Path.Admin.Exchange.Inbound.Items { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Exchange.Inbound.Items {
    public func create(
        _ query: MedusaContracts2.Admin.Exchanges.Inbound.Items.Request.CreateQuery,
        _ request: MedusaContracts2.Admin.Exchanges.Inbound.Items.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminExchangeReturnResponse {
        try await self.contract.admin.exchanges.inbound.items.create(id: self.id, query, request)
    }
}
