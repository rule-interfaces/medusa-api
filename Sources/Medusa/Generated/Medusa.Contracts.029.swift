public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MedusaContracts.API.Store.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transfer: Transfer.Interface, Sendable {
        public protocol Interface {
            var accept: MedusaContracts.API.Store.Orders.Transfer.Accept { get }
            var cancel: MedusaContracts.API.Store.Orders.Transfer.Cancel { get }
            var decline: MedusaContracts.API.Store.Orders.Transfer.Decline { get }
            var request: MedusaContracts.API.Store.Orders.Transfer.Request { get }
        }
    }
}

extension MedusaContracts.API.Store.Orders.Transfer: HTTP.Interface {}
