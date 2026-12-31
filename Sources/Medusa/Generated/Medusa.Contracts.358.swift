public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store {
    public struct ProductTags: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var productTags: Medusa.Path.Store.ProductTags { .init(contract: contract) }
}

extension Medusa.Path.Store.ProductTags {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        q: String? = nil,
        id: MedusaContracts.API.Store.ProductTags.Request.ListQuery.Id? = nil,
        value: MedusaContracts.API.Store.ProductTags.Request.ListQuery.Value? = nil,
        createdAt: MedusaContracts.API.Store.ProductTags.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts.API.Store.ProductTags.Request.ListQuery.UpdatedAt? = nil,
        withDeleted: Bool? = nil,
        locale: String? = nil,
        externalId: MedusaContracts.API.Store.ProductTags.Request.ListQuery.ExternalId? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.StoreProductTagListResponse {
        try await self.contract.store.productTags.list(
            MedusaContracts.API.Store.ProductTags.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                and: and,
                or: or,
                q: q,
                id: id,
                value: value,
                createdAt: createdAt,
                updatedAt: updatedAt,
                withDeleted: withDeleted,
                locale: locale,
                externalId: externalId
            ),
            MedusaContracts.API.Store.ProductTags.Request.ListHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
