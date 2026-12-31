public import Medusa_Types

extension Medusa.Path.Store {
    public struct Collections: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var collections: Medusa.Path.Store.Collections { .init(contract: contract) }
}

extension Medusa.Path.Store.Collections {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        title: MedusaContracts.API.Store.Collections.Request.ListQuery.Title? = nil,
        createdAt: MedusaContracts.API.Store.Collections.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts.API.Store.Collections.Request.ListQuery.UpdatedAt? = nil,
        handle: MedusaContracts.API.Store.Collections.Request.ListQuery.Handle? = nil,
        q: String? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil,
        id: MedusaContracts.API.Store.Collections.Request.ListQuery.Id? = nil,
        locale: String? = nil,
        externalId: MedusaContracts.API.Store.Collections.Request.ListQuery.ExternalId? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Collections.Reply.List {
        try await self.contract.store.collections.list(
            MedusaContracts.API.Store.Collections.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                title: title,
                createdAt: createdAt,
                updatedAt: updatedAt,
                handle: handle,
                q: q,
                and: and,
                or: or,
                withDeleted: withDeleted,
                id: id,
                locale: locale,
                externalId: externalId
            ),
            MedusaContracts.API.Store.Collections.Request.ListHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
