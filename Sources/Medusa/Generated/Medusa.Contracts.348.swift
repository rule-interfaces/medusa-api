public import JSON
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store.Customers {
    public struct Me: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store.Customers {
    public var me: Medusa.Path.Store.Customers.Me { .init(contract: contract) }
}

extension Medusa.Path.Store.Customers.Me {
    public func get(fields: String? = nil, locale: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> Medusa.StoreCustomerResponse {
        try await self.contract.store.customers.me.get(
            MedusaContracts.API.Store.Customers.Me.Request.GetQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.Customers.Me.Request.GetHeaders(xMedusaLocale: xMedusaLocale)
        )
    }

    public func update(
        fields: String? = nil,
        locale: String? = nil,
        companyName: String? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        phone: String? = nil,
        metadata: JSON? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.StoreCustomerResponse {
        try await self.contract.store.customers.me.update(
            MedusaContracts.API.Store.Customers.Me.Request.UpdateQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.Customers.Me.Request.UpdateHeaders(xMedusaLocale: xMedusaLocale),
            MedusaContracts.API.Store.Customers.Me.Request.Update(companyName: companyName, firstName: firstName, lastName: lastName, phone: phone, metadata: metadata)
        )
    }
}
