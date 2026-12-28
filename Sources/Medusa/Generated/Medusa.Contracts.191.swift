public import Medusa_Types

extension Medusa.Path.Admin.Exchange {
    public struct Outbound: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Exchange {
    public var outbound: Medusa.Path.Admin.Exchange.Outbound { .init(contract: contract, id: id) }
}
