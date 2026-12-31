public import Medusa_Contracts_2
public import Medusa_Types_2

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
        fields: String? = nil,
        items: [MedusaContracts2.Admin.Exchanges.Inbound.Items.Request.Create.Items]? = nil,
        locationId: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminExchangeReturnResponse {
        try await self.contract.admin.exchanges.inbound.items.create(
            id: self.id,
            MedusaContracts2.Admin.Exchanges.Inbound.Items.Request.CreateQuery(fields: fields),
            MedusaContracts2.Admin.Exchanges.Inbound.Items.Request.Create(items: items, locationId: locationId)
        )
    }
}
