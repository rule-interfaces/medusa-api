public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MedusaContracts4.Admin.Products.Variants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Images: Images.Interface, Sendable {
        public protocol Interface {
            var batch: MedusaContracts4.Admin.Products.Variants.Images.Batch { get }
        }
    }
}

extension MedusaContracts4.Admin.Products.Variants.Images: HTTP.Interface {}
