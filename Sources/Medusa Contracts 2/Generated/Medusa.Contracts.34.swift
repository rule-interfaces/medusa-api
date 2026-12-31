public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Medusa_Types
public import Medusa_Types_1
public import Medusa_Types_2

extension MedusaContracts2.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fulfillments: Fulfillments.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: MedusaContracts2.Admin.Fulfillments.Request.CreateQuery,
                _ request: MedusaContracts2.Admin.Fulfillments.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminFulfillmentResponse
            func cancel(id: String, _ query: MedusaContracts2.Admin.Fulfillments.Request.CancelQuery) async throws(Medusa.Failure) -> Medusa.AdminFulfillmentResponse
            func shipment(
                id: String,
                _ query: MedusaContracts2.Admin.Fulfillments.Request.ShipmentQuery,
                _ request: MedusaContracts2.Admin.Fulfillments.Request.Shipment
            ) async throws(Medusa.Failure) -> Medusa.AdminFulfillmentResponse
        }
    }
}

extension MedusaContracts2.Admin.Fulfillments: HTTP.Interface {}

extension MedusaContracts2.Admin.Fulfillments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/fulfillments"
        HTTP.Query.form(MedusaContracts2.Admin.Fulfillments.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts2.Admin.Fulfillments.Request.Create.self)
    }
}

extension MedusaContracts2.Admin.Fulfillments.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/fulfillments"
        \.id
        "cancel"
        HTTP.Query.form(MedusaContracts2.Admin.Fulfillments.Request.CancelQuery.self)
    }
}

extension MedusaContracts2.Admin.Fulfillments.Shipment: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/fulfillments"
        \.id
        "shipment"
        HTTP.Query.form(MedusaContracts2.Admin.Fulfillments.Request.ShipmentQuery.self)
        HTTP.Body.json(MedusaContracts2.Admin.Fulfillments.Request.Shipment.self)
    }
}

extension MedusaContracts2.Admin.Fulfillments {
    public enum Request {}
}

extension MedusaContracts2.Admin.Fulfillments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts2.Admin.Fulfillments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var locationId: String
        public var providerId: String
        public var deliveryAddress: Medusa.AdminFulfillmentDeliveryAddress
        public var items: [Medusa.AdminCreateFulfillmentItem]
        public var labels: [Medusa.AdminCreateFulfillmentLabel]
        public var orderId: String
        public var shippingOptionId: String?
        public var data: JSON?
        public var packedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var shippedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deliveredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metadata: JSON?

        public init(
            locationId: String,
            providerId: String,
            deliveryAddress: Medusa.AdminFulfillmentDeliveryAddress,
            items: [Medusa.AdminCreateFulfillmentItem],
            labels: [Medusa.AdminCreateFulfillmentLabel],
            orderId: String,
            shippingOptionId: String? = nil,
            data: JSON? = nil,
            packedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shippedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deliveredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            canceledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metadata: JSON? = nil
        ) {
            self.locationId = locationId
            self.providerId = providerId
            self.deliveryAddress = deliveryAddress
            self.items = items
            self.labels = labels
            self.orderId = orderId
            self.shippingOptionId = shippingOptionId
            self.data = data
            self.packedAt = packedAt
            self.shippedAt = shippedAt
            self.deliveredAt = deliveredAt
            self.canceledAt = canceledAt
            self.metadata = metadata
        }
    }
}

extension MedusaContracts2.Admin.Fulfillments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CancelQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts2.Admin.Fulfillments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ShipmentQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension MedusaContracts2.Admin.Fulfillments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipment: Hashable, Sendable, JSON.Coded {
        public var labels: [Medusa.AdminCreateFulfillmentLabel]

        public init(labels: [Medusa.AdminCreateFulfillmentLabel]) {
            self.labels = labels
        }
    }
}
