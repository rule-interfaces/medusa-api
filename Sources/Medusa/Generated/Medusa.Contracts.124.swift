public import Medusa_Contracts_4
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct Returns: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var returns: Medusa.Path.Admin.Returns { .init(contract: contract) }
}

extension Medusa.Path.Admin.Returns {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        id: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Id? = nil,
        status: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Status? = nil,
        createdAt: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt? = nil,
        withDeleted: Bool? = nil,
        orderId: MedusaContracts4.Admin.Returns.RequestValues.ListQuery.OrderId? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts4.Admin.Returns.Reply.List {
        try await self.contract.admin.returns.list(
            MedusaContracts4.Admin.Returns.RequestValues.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                id: id,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
                withDeleted: withDeleted,
                orderId: orderId
            )
        )
    }

    public func create(
        _ query: MedusaContracts4.Admin.Returns.RequestValues.CreateQuery,
        _ request: MedusaContracts4.Admin.Returns.RequestValues.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminOrderReturnResponse {
        try await self.contract.admin.returns.create(query, request)
    }
}
