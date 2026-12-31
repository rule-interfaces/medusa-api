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

extension MedusaContracts4.Admin.Promotions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RuleAttributeOptions: RuleAttributeOptions.Interface, Sendable {
        public protocol Interface {
            func get(
                ruleType: String,
                _ query: MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Request.GetQuery
            ) async throws(Medusa.Failure) -> MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Reply.Get
        }
    }
}

extension MedusaContracts4.Admin.Promotions.RuleAttributeOptions: HTTP.Interface {}

extension MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/promotions/rule-attribute-options"
        \.ruleType
        HTTP.Query.form(MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Request.GetQuery.self)
    }
}

extension MedusaContracts4.Admin.Promotions.RuleAttributeOptions {
    public enum Request {}
}

extension MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var promotionType: MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Request.GetQuery.PromotionType?
        public var applicationMethodType: MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Request.GetQuery.ApplicationMethodType?
        public var applicationMethodTargetType: MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Request.GetQuery.ApplicationMethodTargetType?

        public init(
            promotionType: MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Request.GetQuery.PromotionType? = nil,
            applicationMethodType: MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Request.GetQuery.ApplicationMethodType? = nil,
            applicationMethodTargetType: MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Request.GetQuery.ApplicationMethodTargetType? = nil
        ) {
            self.promotionType = promotionType
            self.applicationMethodType = applicationMethodType
            self.applicationMethodTargetType = applicationMethodTargetType
        }
    }
}

extension MedusaContracts4.Admin.Promotions.RuleAttributeOptions {
    public enum Reply {}
}

extension MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var attributes: [Medusa.AdminRuleAttributeOption]

        public init(attributes: [Medusa.AdminRuleAttributeOption]) {
            self.attributes = attributes
        }
    }
}

extension MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Request.GetQuery.PromotionType {
    public var description: String { rawValue }
}

extension MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Request.GetQuery.ApplicationMethodType {
    public var description: String { rawValue }
}

extension MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Request.GetQuery.ApplicationMethodTargetType {
    public var description: String { rawValue }
}

extension MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Request.GetQuery {
    public enum PromotionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
        case buyget
    }
}

extension MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Request.GetQuery {
    public enum ApplicationMethodType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case percentage
    }
}

extension MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Request.GetQuery {
    public enum ApplicationMethodTargetType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case items
        case shippingMethods = "shipping_methods"
        case order
    }
}
