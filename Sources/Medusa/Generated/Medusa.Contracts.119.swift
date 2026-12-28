public import Medusa_Contracts_4
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.PropertyLabels {
    public struct Batch: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.PropertyLabels {
    public var batch: Medusa.Path.Admin.PropertyLabels.Batch { .init(contract: contract) }
}

extension Medusa.Path.Admin.PropertyLabels.Batch {
    public func create(
        create: [MedusaContracts4.Admin.PropertyLabels.Batch.Request.Create.CreateValue]? = nil,
        update: [MedusaContracts4.Admin.PropertyLabels.Batch.Request.Create.Update]? = nil,
        delete: [String]? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminBatchPropertyLabelResponse {
        try await self.contract.admin.propertyLabels.batch.create(MedusaContracts4.Admin.PropertyLabels.Batch.Request.Create(create: create, update: update, delete: delete))
    }
}
