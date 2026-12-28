import Medusa_Contracts_4
public import Medusa_Types

extension Medusa.Path.Admin.Products.Import {
    public struct Item: Sendable {
        package let contract: MedusaContracts.API
        package let transactionId: String
    }
}

extension Medusa.Path.Admin.Products.Import {
    public func callAsFunction(_ transactionId: String) -> Medusa.Path.Admin.Products.Import.Item { .init(contract: contract, transactionId: transactionId) }
}

extension Medusa.Path.Admin.Products.Import.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func confirm() async throws(Medusa.Failure) { try await self.contract.admin.products.`import`.confirm(transactionId: self.transactionId) }
}
