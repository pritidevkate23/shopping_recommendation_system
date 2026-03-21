package org.techhub.repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import org.techhub.model.CategoryModel;


@Repository("categoryRepo")
public class CategoryRepoImpl implements CategoryRepo{

	@Autowired
	JdbcTemplate jdbcTemplate;
	@Override
	public boolean isAddCategory(CategoryModel model) {
	    int value=jdbcTemplate.update("insert into categories values('0',?)",
				new Object[] {model.getCname()});
		return value>0?true:false;
	}
	@Override
	public List<CategoryModel> getAllCategory() {
		
		List<CategoryModel> list=jdbcTemplate.query("select * from categories", new RowMapper<CategoryModel>()
				{

					@Override
					public CategoryModel mapRow(ResultSet rs, int rowNum) throws SQLException {
						CategoryModel model = new CategoryModel();
						model.setCname(rs.getString("cname"));
						model.setCid(rs.getInt("cid"));
						return model;
					}		
				});
		return list;
	}
	@Override
	public boolean isDeleteCategoryById(int categoryId) {
		
			int value=jdbcTemplate.update("delete from categories where cid=?",new Object[] {categoryId});
			
			return value>0?true:false;
		}
	@Override
	public boolean isFinalUpdate(CategoryModel model) {
		int value =jdbcTemplate.update("update categories set cname=? where cid=?", new Object[] {model.getCname(), model.getCid()});
		return value>0?true:false;
	}
	@Override
	public List<CategoryModel> getCategoryByName(String name) {
			List<CategoryModel> courseList=jdbcTemplate.query("select * from categories where cname like '%"+name+"%'", new RowMapper<CategoryModel>()
					{

						@Override
						public CategoryModel mapRow(ResultSet rs, int rowNum) throws SQLException {
							// TODO Auto-generated method stub
							CategoryModel model=new CategoryModel();
							model.setCid(rs.getInt(1));
							model.setCname(rs.getString(2));
							return model;
						}
				
					});
			return courseList;
		}
}
