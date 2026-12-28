public import Medusa_Contracts_5
public import Medusa_Types

extension Medusa.Path.Admin.ShippingOption.Rules {
    public struct Batch: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.ShippingOption.Rules {
    public var batch: Medusa.Path.Admin.ShippingOption.Rules.Batch { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.ShippingOption.Rules.Batch {
    public func create(
        _ query: MedusaContracts5.Admin.ShippingOptions.Rules.Batch.Request.CreateQuery,
        _ request: MedusaContracts5.Admin.ShippingOptions.Rules.Batch.Request.Create
    ) async throws(Medusa.Failure) -> MedusaContracts5.Admin.ShippingOptions.Rules.Batch.Reply.Create {
        try await self.contract.admin.shippingOptions.rules.batch.create(id: self.id, query, request)
    }
}
