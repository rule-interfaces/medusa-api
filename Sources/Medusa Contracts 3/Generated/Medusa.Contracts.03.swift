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
public import Medusa_Types_1
public import Medusa_Types_2

extension MedusaContracts3.Admin.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fulfillments: Fulfillments.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ query: MedusaContracts3.Admin.Orders.Fulfillments.Request.CreateQuery,
                _ request: MedusaContracts3.Admin.Orders.Fulfillments.Request.Create
            ) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse
            func cancel(id: String, fulfillmentId: String, _ request: MedusaContracts3.Admin.Orders.Fulfillments.Request.Cancel) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse
            func markAsDelivered(
                id: String,
                fulfillmentId: String,
                _ query: MedusaContracts3.Admin.Orders.Fulfillments.Request.MarkAsDeliveredQuery,
                _ request: MedusaContracts3.Admin.Orders.Fulfillments.Request.MarkAsDelivered
            ) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse
            func shipments(
                id: String,
                fulfillmentId: String,
                _ query: MedusaContracts3.Admin.Orders.Fulfillments.Request.ShipmentsQuery,
                _ request: MedusaContracts3.Admin.Orders.Fulfillments.Request.Shipments
            ) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse
        }
    }
}

extension MedusaContracts3.Admin.Orders.Fulfillments: HTTP.Interface {}

extension MedusaContracts3.Admin.Orders.Fulfillments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/orders"
        \.id
        "fulfillments"
        HTTP.Query.form(MedusaContracts3.Admin.Orders.Fulfillments.Request.CreateQuery.self)
        HTTP.Body.json(MedusaContracts3.Admin.Orders.Fulfillments.Request.Create.self)
    }
}

extension MedusaContracts3.Admin.Orders.Fulfillments.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/orders"
        \.id
        "fulfillments"
        \.fulfillmentId
        "cancel"
        HTTP.Body.json(MedusaContracts3.Admin.Orders.Fulfillments.Request.Cancel.self)
    }
}

extension MedusaContracts3.Admin.Orders.Fulfillments.MarkAsDelivered: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/orders"
        \.id
        "fulfillments"
        \.fulfillmentId
        "mark-as-delivered"
        HTTP.Query.form(MedusaContracts3.Admin.Orders.Fulfillments.Request.MarkAsDeliveredQuery.self)
        HTTP.Body.json(MedusaContracts3.Admin.Orders.Fulfillments.Request.MarkAsDelivered.self)
    }
}

extension MedusaContracts3.Admin.Orders.Fulfillments.Shipments: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/orders"
        \.id
        "fulfillments"
        \.fulfillmentId
        "shipments"
        HTTP.Query.form(MedusaContracts3.Admin.Orders.Fulfillments.Request.ShipmentsQuery.self)
        HTTP.Body.json(MedusaContracts3.Admin.Orders.Fulfillments.Request.Shipments.self)
    }
}

extension MedusaContracts3.Admin.Orders.Fulfillments {
    public enum Request {}
}

extension MedusaContracts3.Admin.Orders.Fulfillments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var version: Double?

        public init(fields: String? = nil, version: Double? = nil) {
            self.fields = fields
            self.version = version
        }
    }
}

extension MedusaContracts3.Admin.Orders.Fulfillments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var items: [MedusaContracts3.Admin.Orders.Fulfillments.Request.Create.Items]
        public var locationId: String
        public var metadata: JSON
        public var noNotification: Bool?
        public var deliveryAddress: Medusa.AdminFulfillmentDeliveryAddress?
        public var additionalData: JSON?

        public init(
            items: [MedusaContracts3.Admin.Orders.Fulfillments.Request.Create.Items],
            locationId: String,
            metadata: JSON,
            noNotification: Bool? = nil,
            deliveryAddress: Medusa.AdminFulfillmentDeliveryAddress? = nil,
            additionalData: JSON? = nil
        ) {
            self.items = items
            self.locationId = locationId
            self.metadata = metadata
            self.noNotification = noNotification
            self.deliveryAddress = deliveryAddress
            self.additionalData = additionalData
        }
    }
}

extension MedusaContracts3.Admin.Orders.Fulfillments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var noNotification: Bool?
        public var additionalData: JSON?

        public init(noNotification: Bool? = nil, additionalData: JSON? = nil) {
            self.noNotification = noNotification
            self.additionalData = additionalData
        }
    }
}

extension MedusaContracts3.Admin.Orders.Fulfillments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MarkAsDeliveredQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var version: Double?

        public init(fields: String? = nil, version: Double? = nil) {
            self.fields = fields
            self.version = version
        }
    }
}

extension MedusaContracts3.Admin.Orders.Fulfillments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarkAsDelivered: Hashable, Sendable, JSON.Coded {
        public var noNotification: Bool?

        public init(noNotification: Bool? = nil) {
            self.noNotification = noNotification
        }
    }
}

extension MedusaContracts3.Admin.Orders.Fulfillments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ShipmentsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var version: Double?

        public init(fields: String? = nil, version: Double? = nil) {
            self.fields = fields
            self.version = version
        }
    }
}

extension MedusaContracts3.Admin.Orders.Fulfillments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipments: Hashable, Sendable, JSON.Coded {
        public var items: [MedusaContracts3.Admin.Orders.Fulfillments.Request.Shipments.Items]
        public var metadata: JSON
        public var labels: [MedusaContracts3.Admin.Orders.Fulfillments.Request.Shipments.Labels]?
        public var noNotification: Bool?
        public var additionalData: JSON?

        public init(
            items: [MedusaContracts3.Admin.Orders.Fulfillments.Request.Shipments.Items],
            metadata: JSON,
            labels: [MedusaContracts3.Admin.Orders.Fulfillments.Request.Shipments.Labels]? = nil,
            noNotification: Bool? = nil,
            additionalData: JSON? = nil
        ) {
            self.items = items
            self.metadata = metadata
            self.labels = labels
            self.noNotification = noNotification
            self.additionalData = additionalData
        }
    }
}

extension MedusaContracts3.Admin.Orders.Fulfillments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var quantity: Double

        public init(id: String, quantity: Double) {
            self.id = id
            self.quantity = quantity
        }
    }
}

extension MedusaContracts3.Admin.Orders.Fulfillments.Request.Shipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var quantity: Double

        public init(id: String, quantity: Double) {
            self.id = id
            self.quantity = quantity
        }
    }
}

extension MedusaContracts3.Admin.Orders.Fulfillments.Request.Shipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Labels: Hashable, Sendable, JSON.Coded {
        public var trackingNumber: String
        public var trackingUrl: String
        public var labelUrl: String

        public init(trackingNumber: String, trackingUrl: String, labelUrl: String) {
            self.trackingNumber = trackingNumber
            self.trackingUrl = trackingUrl
            self.labelUrl = labelUrl
        }
    }
}
