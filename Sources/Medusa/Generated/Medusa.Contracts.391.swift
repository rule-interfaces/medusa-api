public import Medusa_Types

extension Medusa.Path.Store {
    public struct Region: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store {
    public func region(_ id: String) -> Medusa.Path.Store.Region { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.Region {
    public func get(fields: String? = nil, locale: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Regions.Reply.Get {
        try await self.contract.store.regions.get(
            id: self.id,
            MedusaContracts.API.Store.Regions.Request.GetQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.Regions.Request.GetHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
