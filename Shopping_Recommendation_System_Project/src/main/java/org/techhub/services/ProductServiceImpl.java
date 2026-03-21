package org.techhub.services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.techhub.model.CategoryModel;
import org.techhub.model.ProductModel;
import org.techhub.repository.CategoryRepo;
import org.techhub.repository.ProductRepo;

@Service("productService")
public class ProductServiceImpl implements ProductService {

    @Autowired
    ProductRepo productRepo;

    @Autowired
	CategoryRepo categoryRepo;
    
    @Override
    public boolean isAddProduct(ProductModel productModel) {

            return productRepo.isAddProduct(productModel);
     }

	@Override
	public List<ProductModel> getAllProducts() {
		// TODO Auto-generated method stub
		return productRepo.getAllProducts();
	}

	@Override
	public boolean isDeleteProductById(int productId) {
		// TODO Auto-generated method stub
		return productRepo.isDeleteProductById(productId);
	}

	@Override
	public boolean isUpdateProduct(ProductModel productmodel) {
		// TODO Auto-generated method stub
		return productRepo.isUpdateProduct(productmodel);
	}

	@Override
	public ProductModel getProductById(int pid) {
		// TODO Auto-generated method stub
	        return productRepo.getProductById(pid);
	    }

	@Override
	public List<ProductModel> searchProductByName(String name) {
		// TODO Auto-generated method stub
		    return productRepo.searchProductByName(name);
		}
	
}