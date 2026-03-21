package org.techhub.services;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.techhub.model.CategoryModel;
import org.techhub.repository.CategoryRepo;

@Service("categoryService")
public class CategoryServiceImpl implements CategoryService{

	@Autowired
	CategoryRepo categoryRepo;
	
	@Override
	public boolean isAddCategory(CategoryModel model) {
		return categoryRepo.isAddCategory(model);
	}

	@Override
	public List<CategoryModel> getAllCategory() {
		return categoryRepo.getAllCategory();
	}

	@Override
	public boolean isDeleteCategoryById(int categoryId) {	
		
			boolean b=categoryRepo.isDeleteCategoryById(categoryId);
			return b;
		}

	@Override
	public boolean isFinalUpdate(CategoryModel model) {
		return categoryRepo.isFinalUpdate(model);
	}

	@Override
	public List<CategoryModel> getCategoryByName(String name) {
		
		return categoryRepo.getCategoryByName(name);
	}
}
