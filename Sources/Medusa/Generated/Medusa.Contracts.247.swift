public import Medusa_Contracts_3

extension Medusa.Path.Admin.Product {
    public struct Options: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Product {
    public var options: Medusa.Path.Admin.Product.Options { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Product.Options {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        id: MedusaContracts3.Admin.Products.Options.Request.ListQuery.Id? = nil,
        title: MedusaContracts3.Admin.Products.Options.Request.ListQuery.Title? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil,
        isExclusive: Bool? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts3.Admin.Products.Options.Reply.List {
        try await self.contract.admin.products.options.list(
            id: self.id,
            MedusaContracts3.Admin.Products.Options.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                q: q,
                id: id,
                title: title,
                and: and,
                or: or,
                withDeleted: withDeleted,
                isExclusive: isExclusive
            )
        )
    }
}
