public import JSON
import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct ProductOption: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func productOption(_ id: String) -> Medusa.Path.Admin.ProductOption { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.ProductOption {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminProductOptionResponse {
        try await self.contract.admin.productOptions.get(id: self.id, MedusaContracts3.Admin.ProductOptions.Request.GetQuery(fields: fields))
    }

    public func update(
        title: String? = nil,
        values: [String]? = nil,
        id: String? = nil,
        ranks: JSON? = nil,
        isExclusive: Bool? = nil,
        metadata: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminProductOptionResponse {
        try await self.contract.admin.productOptions.update(
            id: self.id,
            MedusaContracts3.Admin.ProductOptions.Request.Update(title: title, values: values, id: id, ranks: ranks, isExclusive: isExclusive, metadata: metadata)
        )
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminProductOptionDeleteResponse { try await self.contract.admin.productOptions.delete(id: self.id) }
}
