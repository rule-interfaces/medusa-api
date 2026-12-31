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

extension MedusaContracts3.Admin.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transfer: Transfer.Interface, Sendable {
        public protocol Interface {
            var cancel: MedusaContracts3.Admin.Orders.Transfer.Cancel { get }
            var guest: MedusaContracts3.Admin.Orders.Transfer.Guest { get }
            func callAsFunction(
                id: String,
                _ query: MedusaContracts3.Admin.Orders.Transfer.RequestValues.CallAsFunctionQuery,
                _ request: MedusaContracts3.Admin.Orders.Transfer.RequestValues.CallAsFunction
            ) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse
        }
    }
}

extension MedusaContracts3.Admin.Orders.Transfer: HTTP.Interface {}

extension MedusaContracts3.Admin.Orders.Transfer.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/orders"
        \.id
        "transfer"
        HTTP.Query.form(MedusaContracts3.Admin.Orders.Transfer.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(MedusaContracts3.Admin.Orders.Transfer.RequestValues.CallAsFunction.self)
    }
}

extension MedusaContracts3.Admin.Orders.Transfer {
    public enum RequestValues {}
}

extension MedusaContracts3.Admin.Orders.Transfer.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var version: Double?

        public init(fields: String? = nil, version: Double? = nil) {
            self.fields = fields
            self.version = version
        }
    }
}

extension MedusaContracts3.Admin.Orders.Transfer.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var customerId: String
        public var description: String?
        public var internalNote: String?
        public var updateOrderEmail: Bool?

        public init(customerId: String, description: String? = nil, internalNote: String? = nil, updateOrderEmail: Bool? = nil) {
            self.customerId = customerId
            self.description = description
            self.internalNote = internalNote
            self.updateOrderEmail = updateOrderEmail
        }
    }
}
