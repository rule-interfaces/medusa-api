public import Medusa_Types

extension Medusa.Path.Admin.Claim {
    public struct Inbound: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Claim {
    public var inbound: Medusa.Path.Admin.Claim.Inbound { .init(contract: contract, id: id) }
}
