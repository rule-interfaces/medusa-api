public import Medusa_Contracts_1
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct Collection: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func collection(_ id: String) -> Medusa.Path.Admin.Collection { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Collection {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminCollectionResponse {
        try await self.contract.admin.collections.get(id: self.id, MedusaContracts1.Admin.Collections.Request.GetQuery(fields: fields))
    }

    public func update(
        _ query: MedusaContracts1.Admin.Collections.Request.UpdateQuery,
        _ request: MedusaContracts1.Admin.Collections.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminCollectionResponse {
        try await self.contract.admin.collections.update(id: self.id, query, request)
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminCollectionDeleteResponse { try await self.contract.admin.collections.delete(id: self.id) }

    public func products(
        _ query: MedusaContracts1.Admin.Collections.Request.ProductsQuery,
        _ request: MedusaContracts1.Admin.Collections.Request.Products
    ) async throws(Medusa.Failure) -> Medusa.AdminCollectionResponse {
        try await self.contract.admin.collections.products(id: self.id, query, request)
    }
}
