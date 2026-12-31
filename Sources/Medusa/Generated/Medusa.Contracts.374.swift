public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store {
    public struct Collection: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store {
    public func collection(_ id: String) -> Medusa.Path.Store.Collection { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.Collection {
    public func get(fields: String? = nil, locale: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> Medusa.StoreCollectionResponse {
        try await self.contract.store.collections.get(
            id: self.id,
            MedusaContracts.API.Store.Collections.Request.GetQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.Collections.Request.GetHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
