public import Medusa_Types

extension Medusa.Path.Admin {
    public struct Layouts: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var layouts: Medusa.Path.Admin.Layouts { .init(contract: contract) }
}
