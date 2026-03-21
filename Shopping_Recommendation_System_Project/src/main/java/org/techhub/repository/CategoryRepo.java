package org.techhub.repository;

import java.util.List;

import org.techhub.model.CategoryModel;

public interface CategoryRepo 
{
  public boolean isAddCategory(CategoryModel model);
  public List<CategoryModel> getAllCategory();
  public boolean isDeleteCategoryById(int categoryId);
  public boolean isFinalUpdate(CategoryModel model);
  public List<CategoryModel> getCategoryByName(String name);
}
