public import Medusa_Types

extension Medusa.Path.Admin {
    public struct FulfillmentProvider: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func fulfillmentProvider(_ id: String) -> Medusa.Path.Admin.FulfillmentProvider { .init(contract: contract, id: id) }
}
