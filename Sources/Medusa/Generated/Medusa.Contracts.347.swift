public import Coder
public import Email
public import JSON
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store {
    public struct Customers: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var customers: Medusa.Path.Store.Customers { .init(contract: contract) }
}

extension Medusa.Path.Store.Customers {
    public func create(
        fields: String? = nil,
        locale: String? = nil,
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        companyName: String? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        phone: String? = nil,
        metadata: JSON? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.StoreCustomerResponse {
        try await self.contract.store.customers.create(
            MedusaContracts.API.Store.Customers.Request.CreateQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.Customers.Request.CreateHeaders(xMedusaLocale: xMedusaLocale),
            MedusaContracts.API.Store.Customers.Request.Create(email: email, companyName: companyName, firstName: firstName, lastName: lastName, phone: phone, metadata: metadata)
        )
    }
}
