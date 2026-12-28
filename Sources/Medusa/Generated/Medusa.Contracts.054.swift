public import Medusa_Contracts_1
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct Claims: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var claims: Medusa.Path.Admin.Claims { .init(contract: contract) }
}

extension Medusa.Path.Admin.Claims {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        deletedAt: MedusaContracts1.Admin.Claims.RequestValues.ListQuery.DeletedAt? = nil,
        id: MedusaContracts1.Admin.Claims.RequestValues.ListQuery.Id? = nil,
        orderId: MedusaContracts1.Admin.Claims.RequestValues.ListQuery.OrderId? = nil,
        status: MedusaContracts1.Admin.Claims.RequestValues.ListQuery.Status? = nil,
        createdAt: MedusaContracts1.Admin.Claims.RequestValues.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts1.Admin.Claims.RequestValues.ListQuery.UpdatedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminClaimListResponse {
        try await self.contract.admin.claims.list(
            MedusaContracts1.Admin.Claims.RequestValues.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                deletedAt: deletedAt,
                id: id,
                orderId: orderId,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
                and: and,
                or: or,
                withDeleted: withDeleted
            )
        )
    }

    public func create(
        _ query: MedusaContracts1.Admin.Claims.RequestValues.CreateQuery,
        _ request: MedusaContracts1.Admin.Claims.RequestValues.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminClaimOrderResponse {
        try await self.contract.admin.claims.create(query, request)
    }
}
