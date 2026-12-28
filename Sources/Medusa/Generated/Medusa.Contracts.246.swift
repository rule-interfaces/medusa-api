public import Medusa_Contracts_4
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct Product: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func product(_ id: String) -> Medusa.Path.Admin.Product { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Product {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminProductResponse {
        try await self.contract.admin.products.get(id: self.id, MedusaContracts4.Admin.Products.Request.GetQuery(fields: fields))
    }

    public func update(
        _ query: MedusaContracts4.Admin.Products.Request.UpdateQuery,
        _ request: MedusaContracts4.Admin.Products.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminProductResponse {
        try await self.contract.admin.products.update(id: self.id, query, request)
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminProductDeleteResponse { try await self.contract.admin.products.delete(id: self.id) }
}
