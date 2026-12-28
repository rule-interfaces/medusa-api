public import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct ProductTag: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func productTag(_ id: String) -> Medusa.Path.Admin.ProductTag { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.ProductTag {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminProductTagResponse {
        try await self.contract.admin.productTags.get(id: self.id, MedusaContracts3.Admin.ProductTags.Request.GetQuery(fields: fields))
    }

    public func update(
        _ query: MedusaContracts3.Admin.ProductTags.Request.UpdateQuery,
        _ request: MedusaContracts3.Admin.ProductTags.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminProductTagResponse {
        try await self.contract.admin.productTags.update(id: self.id, query, request)
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminProductTagDeleteResponse { try await self.contract.admin.productTags.delete(id: self.id) }
}
