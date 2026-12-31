public import Medusa_Types

extension Medusa.Path.Admin.Product {
    public struct Image: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let imageId: String
    }
}

extension Medusa.Path.Admin.Product {
    public func image(_ imageId: String) -> Medusa.Path.Admin.Product.Image { .init(contract: contract, id: id, imageId: imageId) }
}
