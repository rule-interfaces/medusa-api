public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_2

extension MedusaContracts5.Admin.TaxRates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ query: MedusaContracts5.Admin.TaxRates.Rules.Request.CreateQuery,
                _ request: MedusaContracts5.Admin.TaxRates.Rules.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminTaxRateResponse
            func delete(
                id: String,
                ruleId: String,
                _ query: MedusaContracts5.Admin.TaxRates.Rules.Request.DeleteQuery
            ) async throws(Medusa.Failure) -> MedusaContracts5.Admin.TaxRates.Rules.Reply.Delete
        }
    }
}

extension MedusaContracts5.Admin.TaxRates.Rules: HTTP.Interface {}

extension MedusaContracts5.Admin.TaxRates.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/tax-rates"
        \.id
        "rules"
        HTTP.Query.form(MedusaContracts5.Admin.TaxRates.Rules.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts5.Admin.TaxRates.Rules.Request.Create.self)
    }
}

extension MedusaContracts5.Admin.TaxRates.Rules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/tax-rates"
        \.id
        "rules"
        \.ruleId
        HTTP.Query.form(MedusaContracts5.Admin.TaxRates.Rules.Request.DeleteQuery.self)
    }
}

extension MedusaContracts5.Admin.TaxRates.Rules {
    public enum Request {}
}

extension MedusaContracts5.Admin.TaxRates.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts5.Admin.TaxRates.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var reference: String
        public var referenceId: String

        public init(reference: String, referenceId: String) {
            self.reference = reference
            self.referenceId = referenceId
        }
    }
}

extension MedusaContracts5.Admin.TaxRates.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts5.Admin.TaxRates.Rules {
    public enum Reply {}
}

extension MedusaContracts5.Admin.TaxRates.Rules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool
        public var parent: Medusa.AdminTaxRate?

        public init(id: String, object: String, deleted: Bool, parent: Medusa.AdminTaxRate? = nil) {
            self.id = id
            self.object = object
            self.deleted = deleted
            self.parent = parent
        }
    }
}
