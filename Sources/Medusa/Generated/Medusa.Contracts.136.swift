public import Medusa_Contracts_5
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct TaxRegions: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var taxRegions: Medusa.Path.Admin.TaxRegions { .init(contract: contract) }
}

extension Medusa.Path.Admin.TaxRegions {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        id: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.Id? = nil,
        countryCode: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CountryCode? = nil,
        provinceCode: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.ProvinceCode? = nil,
        parentId: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.ParentId? = nil,
        createdBy: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedBy? = nil,
        createdAt: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts5.Admin.TaxRegions.Reply.List {
        try await self.contract.admin.taxRegions.list(
            MedusaContracts5.Admin.TaxRegions.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                q: q,
                id: id,
                countryCode: countryCode,
                provinceCode: provinceCode,
                parentId: parentId,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                and: and,
                or: or,
                withDeleted: withDeleted
            )
        )
    }

    public func create(
        _ query: MedusaContracts5.Admin.TaxRegions.Request.CreateQuery,
        _ request: MedusaContracts5.Admin.TaxRegions.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminTaxRegionResponse {
        try await self.contract.admin.taxRegions.create(query, request)
    }
}
