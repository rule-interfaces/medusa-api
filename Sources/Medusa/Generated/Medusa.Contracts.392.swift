public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store {
    public struct ReturnReason: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store {
    public func returnReason(_ id: String) -> Medusa.Path.Store.ReturnReason { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.ReturnReason {
    public func get(fields: String? = nil, locale: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> Medusa.StoreReturnReasonResponse {
        try await self.contract.store.returnReasons.get(
            id: self.id,
            MedusaContracts.API.Store.ReturnReasons.Request.GetQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.ReturnReasons.Request.GetHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
