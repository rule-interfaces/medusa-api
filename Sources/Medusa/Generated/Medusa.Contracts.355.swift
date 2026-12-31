public import Medusa_Types

extension Medusa.Path.Store {
    public struct PaymentProviders: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var paymentProviders: Medusa.Path.Store.PaymentProviders { .init(contract: contract) }
}

extension Medusa.Path.Store.PaymentProviders {
    public func list(
        regionId: String,
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        withDeleted: Bool? = nil,
        locale: String? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.PaymentProviders.Reply.List {
        try await self.contract.store.paymentProviders.list(
            MedusaContracts.API.Store.PaymentProviders.Request.ListQuery(regionId: regionId, fields: fields, offset: offset, limit: limit, order: order, withDeleted: withDeleted, locale: locale),
            MedusaContracts.API.Store.PaymentProviders.Request.ListHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
