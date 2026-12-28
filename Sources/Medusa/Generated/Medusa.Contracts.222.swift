public import Medusa_Contracts_3
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct Order: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func order(_ id: String) -> Medusa.Path.Admin.Order { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Order {
    public func get(fields: String? = nil, version: Double? = nil) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.orders.get(id: self.id, MedusaContracts3.Admin.Orders.Request.GetQuery(fields: fields, version: version))
    }

    public func update(_ query: MedusaContracts3.Admin.Orders.Request.UpdateQuery, _ request: MedusaContracts3.Admin.Orders.Request.Update) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.orders.update(id: self.id, query, request)
    }

    public func archive(fields: String? = nil, version: Double? = nil) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.orders.archive(id: self.id, MedusaContracts3.Admin.Orders.Request.ArchiveQuery(fields: fields, version: version))
    }

    public func cancel(fields: String? = nil, version: Double? = nil) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.orders.cancel(id: self.id, MedusaContracts3.Admin.Orders.Request.CancelQuery(fields: fields, version: version))
    }

    public func complete(
        _ query: MedusaContracts3.Admin.Orders.Request.CompleteQuery,
        _ request: MedusaContracts3.Admin.Orders.Request.Complete
    ) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.orders.complete(id: self.id, query, request)
    }

    public func creditLines(
        _ query: MedusaContracts3.Admin.Orders.Request.CreditLinesQuery,
        _ request: MedusaContracts3.Admin.Orders.Request.CreditLines
    ) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.orders.creditLines(id: self.id, query, request)
    }
}
