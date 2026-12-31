public import Medusa_Contracts_4
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct RefundReasons: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var refundReasons: Medusa.Path.Admin.RefundReasons { .init(contract: contract) }
}

extension Medusa.Path.Admin.RefundReasons {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        id: MedusaContracts4.Admin.RefundReasons.Request.ListQuery.Id? = nil,
        q: String? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts4.Admin.RefundReasons.Reply.List {
        try await self.contract.admin.refundReasons.list(
            MedusaContracts4.Admin.RefundReasons.Request.ListQuery(fields: fields, offset: offset, limit: limit, order: order, id: id, q: q, and: and, or: or, withDeleted: withDeleted)
        )
    }

    public func create(label: String, code: String, fields: String? = nil, description: String? = nil) async throws(Medusa.Failure) -> Medusa.RefundReasonResponse {
        try await self.contract.admin.refundReasons.create(
            MedusaContracts4.Admin.RefundReasons.Request.CreateQuery(fields: fields),
            MedusaContracts4.Admin.RefundReasons.Request.Create(label: label, code: code, description: description)
        )
    }
}
