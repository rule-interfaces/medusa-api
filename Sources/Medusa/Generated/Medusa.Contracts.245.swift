public import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct ProductType: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func productType(_ id: String) -> Medusa.Path.Admin.ProductType { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.ProductType {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminProductTypeResponse {
        try await self.contract.admin.productTypes.get(id: self.id, MedusaContracts3.Admin.ProductTypes.Request.GetQuery(fields: fields))
    }

    public func update(
        _ query: MedusaContracts3.Admin.ProductTypes.Request.UpdateQuery,
        _ request: MedusaContracts3.Admin.ProductTypes.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminProductTypeResponse {
        try await self.contract.admin.productTypes.update(id: self.id, query, request)
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminProductTypeDeleteResponse { try await self.contract.admin.productTypes.delete(id: self.id) }
}
