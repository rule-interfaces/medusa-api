public import Medusa_Types

extension Medusa.Path.Admin.Product {
    public struct Images: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Product {
    public var images: Medusa.Path.Admin.Product.Images { .init(contract: contract, id: id) }
}
