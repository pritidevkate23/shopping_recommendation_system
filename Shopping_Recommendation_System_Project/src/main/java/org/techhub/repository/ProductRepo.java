package org.techhub.repository;

import java.util.List;

import org.techhub.model.CategoryModel;
import org.techhub.model.ProductModel;

public interface ProductRepo 
{
	 public boolean isAddProduct(ProductModel productModel);
	 public List<ProductModel> getAllProducts();
	 public boolean isDeleteProductById(int productId);
	 public boolean isUpdateProduct(ProductModel model);
	 public ProductModel getProductById(int pid);
	 List<ProductModel> searchProductByName(String name);
	 
}
