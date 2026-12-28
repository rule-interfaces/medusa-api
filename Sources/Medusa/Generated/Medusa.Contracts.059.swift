public import Medusa_Contracts_1
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.Customers {
    public struct Export: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Customers {
    public var export: Medusa.Path.Admin.Customers.Export { .init(contract: contract) }
}

extension Medusa.Path.Admin.Customers.Export {
    public func create(
        _ query: MedusaContracts1.Admin.Customers.Export.Request.CreateQuery,
        _ request: MedusaContracts1.Admin.Customers.Export.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminExportCustomerResponse {
        try await self.contract.admin.customers.export.create(query, request)
    }
}
