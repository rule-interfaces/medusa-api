public import Medusa_Types

extension Medusa.Path.Admin {
    public struct FulfillmentSets: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var fulfillmentSets: Medusa.Path.Admin.FulfillmentSets { .init(contract: contract) }
}
