public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MedusaContracts4.Admin.Products.Images {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Variants: Variants.Interface, Sendable {
        public protocol Interface {
            var batch: MedusaContracts4.Admin.Products.Images.Variants.Batch { get }
        }
    }
}

extension MedusaContracts4.Admin.Products.Images.Variants: HTTP.Interface {}

extension MedusaContracts4.Admin.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Images: Images.Interface, Sendable {
        public protocol Interface {
            var variants: MedusaContracts4.Admin.Products.Images.Variants { get }
        }
    }
}

extension MedusaContracts4.Admin.Products.Images: HTTP.Interface {}
