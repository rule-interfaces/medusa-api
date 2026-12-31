public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa.Path.Store {
    public struct Returns: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var returns: Medusa.Path.Store.Returns { .init(contract: contract) }
}

extension Medusa.Path.Store.Returns {
    public func create(
        orderId: String,
        items: [Medusa.StoreCreateReturnItem],
        returnShipping: Medusa.StoreCreateReturnShipping,
        locale: String? = nil,
        note: String? = nil,
        receiveNow: Bool? = nil,
        locationId: String? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.StoreReturnResponse {
        try await self.contract.store.returns.create(
            MedusaContracts.API.Store.Returns.Request.CreateQuery(locale: locale),
            MedusaContracts.API.Store.Returns.Request.CreateHeaders(xMedusaLocale: xMedusaLocale),
            MedusaContracts.API.Store.Returns.Request.Create(orderId: orderId, items: items, returnShipping: returnShipping, note: note, receiveNow: receiveNow, locationId: locationId)
        )
    }
}
