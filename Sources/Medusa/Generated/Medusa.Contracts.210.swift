public import Medusa_Types

extension Medusa.Path.Admin {
    public struct Layout: Sendable {
        package let contract: MedusaContracts.API
        package let zone: String
    }
}

extension Medusa.Path.Admin {
    public func layout(_ zone: String) -> Medusa.Path.Admin.Layout { .init(contract: contract, zone: zone) }
}
