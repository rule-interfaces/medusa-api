public import Medusa_Types

extension Medusa.Path.Store {
    public struct Regions: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var regions: Medusa.Path.Store.Regions { .init(contract: contract) }
}

extension Medusa.Path.Store.Regions {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        id: MedusaContracts.API.Store.Regions.Request.ListQuery.Id? = nil,
        name: MedusaContracts.API.Store.Regions.Request.ListQuery.Name? = nil,
        currencyCode: MedusaContracts.API.Store.Regions.Request.ListQuery.CurrencyCode? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil,
        locale: String? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Regions.Reply.List {
        try await self.contract.store.regions.list(
            MedusaContracts.API.Store.Regions.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                q: q,
                id: id,
                name: name,
                currencyCode: currencyCode,
                and: and,
                or: or,
                withDeleted: withDeleted,
                locale: locale
            ),
            MedusaContracts.API.Store.Regions.Request.ListHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
