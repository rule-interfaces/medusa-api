public import Medusa_Contracts_4
public import Medusa_Types_1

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
        fields: String? = nil,
        create: [Medusa.AdminCreateShippingOptionRule]? = nil,
        update: [Medusa.AdminUpdateShippingOptionRule]? = nil,
        delete: [String]? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts4.Admin.ShippingOptions.Rules.Batch.Reply.Create {
        try await self.contract.admin.shippingOptions.rules.batch.create(
            id: self.id,
            MedusaContracts4.Admin.ShippingOptions.Rules.Batch.Request.CreateQuery(fields: fields),
            MedusaContracts4.Admin.ShippingOptions.Rules.Batch.Request.Create(create: create, update: update, delete: delete)
        )
    }
}
