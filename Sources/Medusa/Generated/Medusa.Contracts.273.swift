public import Medusa_Contracts_4
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct Reservation: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func reservation(_ id: String) -> Medusa.Path.Admin.Reservation { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Reservation {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminReservationResponse {
        try await self.contract.admin.reservations.get(id: self.id, MedusaContracts4.Admin.Reservations.Request.GetQuery(fields: fields))
    }

    public func update(
        _ query: MedusaContracts4.Admin.Reservations.Request.UpdateQuery,
        _ request: MedusaContracts4.Admin.Reservations.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminReservationResponse {
        try await self.contract.admin.reservations.update(id: self.id, query, request)
    }

    public func delete() async throws(Medusa.Failure) -> MedusaContracts4.Admin.Reservations.Reply.Delete { try await self.contract.admin.reservations.delete(id: self.id) }
}
