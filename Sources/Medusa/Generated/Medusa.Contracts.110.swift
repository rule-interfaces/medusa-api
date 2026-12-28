public import JSON
import Medusa_Contracts_4
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.Products {
    public struct Import: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Products {
    public var `import`: Medusa.Path.Admin.Products.Import { .init(contract: contract) }
}

extension Medusa.Path.Admin.Products.Import {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(file: JSON) async throws(Medusa.Failure) -> Medusa.AdminImportProductResponse {
        try await self.contract.admin.products.`import`.create(MedusaContracts4.Admin.Products.Import.Request.Create(file: file))
    }
}
