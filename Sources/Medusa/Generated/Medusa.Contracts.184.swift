import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct Exchange: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func exchange(_ id: String) -> Medusa.Path.Admin.Exchange { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Exchange {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminExchangeResponse {
        try await self.contract.admin.exchanges.get(id: self.id, MedusaContracts2.Admin.Exchanges.RequestValues.GetQuery(fields: fields))
    }

    public func cancel(noNotification: Bool? = nil) async throws(Medusa.Failure) -> Medusa.AdminExchangeResponse {
        try await self.contract.admin.exchanges.cancel(id: self.id, MedusaContracts2.Admin.Exchanges.RequestValues.Cancel(noNotification: noNotification))
    }
}
