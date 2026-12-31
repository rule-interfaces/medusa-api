import Medusa_Contracts_3
public import Medusa_Types

extension Medusa.Path.Admin.Products.Imports {
    public struct Item: Sendable {
        package let contract: MedusaContracts.API
        package let transactionId: String
    }
}

extension Medusa.Path.Admin.Products.Imports {
    public func callAsFunction(_ transactionId: String) -> Medusa.Path.Admin.Products.Imports.Item { .init(contract: contract, transactionId: transactionId) }
}

extension Medusa.Path.Admin.Products.Imports.Item {
    public func confirm() async throws(Medusa.Failure) { try await self.contract.admin.products.imports.confirm(transactionId: self.transactionId) }
}
