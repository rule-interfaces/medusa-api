public import Medusa_Types

extension Medusa.Path.Store {
    public struct ReturnReasons: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var returnReasons: Medusa.Path.Store.ReturnReasons { .init(contract: contract) }
}

extension Medusa.Path.Store.ReturnReasons {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        withDeleted: Bool? = nil,
        locale: String? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.ReturnReasons.Reply.List {
        try await self.contract.store.returnReasons.list(
            MedusaContracts.API.Store.ReturnReasons.Request.ListQuery(fields: fields, offset: offset, limit: limit, order: order, withDeleted: withDeleted, locale: locale),
            MedusaContracts.API.Store.ReturnReasons.Request.ListHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
