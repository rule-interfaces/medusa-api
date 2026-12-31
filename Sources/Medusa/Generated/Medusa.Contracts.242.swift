public import JSON
import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa.Path.Admin.ProductOption {
    public struct Value: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let valueId: String
    }
}

extension Medusa.Path.Admin.ProductOption {
    public func value(_ valueId: String) -> Medusa.Path.Admin.ProductOption.Value { .init(contract: contract, id: id, valueId: valueId) }
}

extension Medusa.Path.Admin.ProductOption.Value {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminProductOptionValueResponse {
        try await self.contract.admin.productOptions.values.get(id: self.id, valueId: self.valueId, MedusaContracts3.Admin.ProductOptions.Values.Request.GetQuery(fields: fields))
    }

    public func update(value: String? = nil, metadata: JSON? = nil) async throws(Medusa.Failure) -> Medusa.AdminProductOptionValueResponse {
        try await self.contract.admin.productOptions.values.update(id: self.id, valueId: self.valueId, MedusaContracts3.Admin.ProductOptions.Values.Request.Update(value: value, metadata: metadata))
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminProductOptionValueDeleteResponse {
        try await self.contract.admin.productOptions.values.delete(id: self.id, valueId: self.valueId)
    }
}
