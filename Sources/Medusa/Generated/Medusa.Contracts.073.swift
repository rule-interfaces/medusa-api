public import JSON
public import Medusa_Contracts_2
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct Exchanges: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var exchanges: Medusa.Path.Admin.Exchanges { .init(contract: contract) }
}

extension Medusa.Path.Admin.Exchanges {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        deletedAt: MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.DeletedAt? = nil,
        id: MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.Id? = nil,
        orderId: MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.OrderId? = nil,
        status: MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.Status? = nil,
        createdAt: MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.UpdatedAt? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts2.Admin.Exchanges.Reply.List {
        try await self.contract.admin.exchanges.list(
            MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery(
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
                withDeleted: withDeleted
            )
        )
    }

    public func create(
        orderId: String,
        fields: String? = nil,
        description: String? = nil,
        internalNote: String? = nil,
        metadata: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminExchangeOrderResponse {
        try await self.contract.admin.exchanges.create(
            MedusaContracts2.Admin.Exchanges.RequestValues.CreateQuery(fields: fields),
            MedusaContracts2.Admin.Exchanges.RequestValues.Create(orderId: orderId, description: description, internalNote: internalNote, metadata: metadata)
        )
    }
}
