public import JSON
import Medusa_Contracts_1
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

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
        fields: String? = nil,
        title: String? = nil,
        handle: String? = nil,
        metadata: JSON? = nil,
        additionalData: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminCollectionResponse {
        try await self.contract.admin.collections.update(
            id: self.id,
            MedusaContracts1.Admin.Collections.Request.UpdateQuery(fields: fields),
            MedusaContracts1.Admin.Collections.Request.Update(title: title, handle: handle, metadata: metadata, additionalData: additionalData)
        )
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminCollectionDeleteResponse { try await self.contract.admin.collections.delete(id: self.id) }

    public func products(fields: String? = nil, add: [String]? = nil, remove: [String]? = nil) async throws(Medusa.Failure) -> Medusa.AdminCollectionResponse {
        try await self.contract.admin.collections.products(
            id: self.id,
            MedusaContracts1.Admin.Collections.Request.ProductsQuery(fields: fields),
            MedusaContracts1.Admin.Collections.Request.Products(add: add, remove: remove)
        )
    }
}
