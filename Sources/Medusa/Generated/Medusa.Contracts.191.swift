public import Medusa_Contracts_2
public import Medusa_Types_2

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
        fields: String? = nil,
        items: [MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.Create.Items]? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminExchangePreviewResponse {
        try await self.contract.admin.exchanges.outbound.items.create(
            id: self.id,
            MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.CreateQuery(fields: fields),
            MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.Create(items: items)
        )
    }
}
