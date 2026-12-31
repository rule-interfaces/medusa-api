public import JSON
import Medusa_Contracts_2
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct OrderChanges: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var orderChanges: Medusa.Path.Admin.OrderChanges { .init(contract: contract) }
}

extension Medusa.Path.Admin {
    public struct OrderEdits: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var orderEdits: Medusa.Path.Admin.OrderEdits { .init(contract: contract) }
}

extension Medusa.Path.Admin.OrderEdits {
    public func create(orderId: String, description: String? = nil, internalNote: String? = nil, metadata: JSON? = nil) async throws(Medusa.Failure) -> Medusa.AdminOrderEditResponse {
        try await self.contract.admin.orderEdits.create(
            MedusaContracts2.Admin.OrderEdits.RequestValues.Create(orderId: orderId, description: description, internalNote: internalNote, metadata: metadata)
        )
    }
}
