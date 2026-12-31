public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store {
    public struct ProductTypes: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var productTypes: Medusa.Path.Store.ProductTypes { .init(contract: contract) }
}

extension Medusa.Path.Store.ProductTypes {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        q: String? = nil,
        id: MedusaContracts.API.Store.ProductTypes.Request.ListQuery.Id? = nil,
        value: MedusaContracts.API.Store.ProductTypes.Request.ListQuery.Value? = nil,
        createdAt: MedusaContracts.API.Store.ProductTypes.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts.API.Store.ProductTypes.Request.ListQuery.UpdatedAt? = nil,
        withDeleted: Bool? = nil,
        locale: String? = nil,
        externalId: MedusaContracts.API.Store.ProductTypes.Request.ListQuery.ExternalId? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.StoreProductTypeListResponse {
        try await self.contract.store.productTypes.list(
            MedusaContracts.API.Store.ProductTypes.Request.ListQuery(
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
            MedusaContracts.API.Store.ProductTypes.Request.ListHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
