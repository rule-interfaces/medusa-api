public import Medusa_Types

extension Medusa.Path.Store {
    public struct Orders: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var orders: Medusa.Path.Store.Orders { .init(contract: contract) }
}

extension Medusa.Path.Store.Orders {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        id: MedusaContracts.API.Store.Orders.Request.ListQuery.Id? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        status: MedusaContracts.API.Store.Orders.Request.ListQuery.Status? = nil,
        withDeleted: Bool? = nil,
        locale: String? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Orders.Reply.List {
        try await self.contract.store.orders.list(
            MedusaContracts.API.Store.Orders.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                id: id,
                and: and,
                or: or,
                status: status,
                withDeleted: withDeleted,
                locale: locale
            ),
            MedusaContracts.API.Store.Orders.Request.ListHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
