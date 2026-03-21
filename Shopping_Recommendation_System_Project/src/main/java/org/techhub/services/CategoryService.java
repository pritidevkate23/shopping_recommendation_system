package org.techhub.services;

import java.util.List;

import org.techhub.model.CategoryModel;

public interface CategoryService 
{
	 public boolean isAddCategory(CategoryModel model);
	 public List<CategoryModel>getAllCategory();
	 public boolean isDeleteCategoryById(int categoryId);
	 public boolean isFinalUpdate(CategoryModel model);
	 public List<CategoryModel> getCategoryByName(String name);
}
