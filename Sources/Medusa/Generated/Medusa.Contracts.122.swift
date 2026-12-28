public import Medusa_Contracts_4
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct Reservations: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var reservations: Medusa.Path.Admin.Reservations { .init(contract: contract) }
}

extension Medusa.Path.Admin.Reservations {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        locationId: MedusaContracts4.Admin.Reservations.Request.ListQuery.LocationId? = nil,
        inventoryItemId: MedusaContracts4.Admin.Reservations.Request.ListQuery.InventoryItemId? = nil,
        lineItemId: MedusaContracts4.Admin.Reservations.Request.ListQuery.LineItemId? = nil,
        createdBy: MedusaContracts4.Admin.Reservations.Request.ListQuery.CreatedBy? = nil,
        description: MedusaContracts4.Admin.Reservations.Request.ListQuery.Description? = nil,
        createdAt: MedusaContracts4.Admin.Reservations.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts4.Admin.Reservations.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts4.Admin.Reservations.Request.ListQuery.DeletedAt? = nil,
        withDeleted: Bool? = nil,
        q: String? = nil,
        quantity: MedusaContracts4.Admin.Reservations.Request.ListQuery.Quantity? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts4.Admin.Reservations.Reply.List {
        try await self.contract.admin.reservations.list(
            MedusaContracts4.Admin.Reservations.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                locationId: locationId,
                inventoryItemId: inventoryItemId,
                lineItemId: lineItemId,
                createdBy: createdBy,
                description: description,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                withDeleted: withDeleted,
                q: q,
                quantity: quantity
            )
        )
    }

    public func create(
        _ query: MedusaContracts4.Admin.Reservations.Request.CreateQuery,
        _ request: MedusaContracts4.Admin.Reservations.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminReservationResponse {
        try await self.contract.admin.reservations.create(query, request)
    }
}
