public import Medusa_Contracts_3
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct PriceLists: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var priceLists: Medusa.Path.Admin.PriceLists { .init(contract: contract) }
}

extension Medusa.Path.Admin.PriceLists {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        id: MedusaContracts3.Admin.PriceLists.Request.ListQuery.Id? = nil,
        startsAt: MedusaContracts3.Admin.PriceLists.Request.ListQuery.StartsAt? = nil,
        endsAt: MedusaContracts3.Admin.PriceLists.Request.ListQuery.EndsAt? = nil,
        status: [MedusaContracts3.Admin.PriceLists.Request.ListQuery.Status]? = nil,
        rulesCount: [Double]? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminPriceListListResponse {
        try await self.contract.admin.priceLists.list(
            MedusaContracts3.Admin.PriceLists.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                q: q,
                id: id,
                startsAt: startsAt,
                endsAt: endsAt,
                status: status,
                rulesCount: rulesCount,
                and: and,
                or: or,
                withDeleted: withDeleted
            )
        )
    }

    public func create(
        _ query: MedusaContracts3.Admin.PriceLists.Request.CreateQuery,
        _ request: MedusaContracts3.Admin.PriceLists.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminPriceListResponse {
        try await self.contract.admin.priceLists.create(query, request)
    }
}
