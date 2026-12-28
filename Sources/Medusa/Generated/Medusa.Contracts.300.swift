public import Medusa_Contracts_5
public import Medusa_Types

extension Medusa.Path.Admin.TaxRate {
    public struct Rule: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let ruleId: String
    }
}

extension Medusa.Path.Admin.TaxRate {
    public func rule(_ ruleId: String) -> Medusa.Path.Admin.TaxRate.Rule { .init(contract: contract, id: id, ruleId: ruleId) }
}

extension Medusa.Path.Admin.TaxRate.Rule {
    public func delete(fields: String? = nil) async throws(Medusa.Failure) -> MedusaContracts5.Admin.TaxRates.Rules.Reply.Delete {
        try await self.contract.admin.taxRates.rules.delete(id: self.id, ruleId: self.ruleId, MedusaContracts5.Admin.TaxRates.Rules.Request.DeleteQuery(fields: fields))
    }
}
