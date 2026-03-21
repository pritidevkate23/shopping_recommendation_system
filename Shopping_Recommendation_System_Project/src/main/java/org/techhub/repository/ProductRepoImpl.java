package org.techhub.repository;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;
import org.techhub.model.ProductModel;

@Repository("productRepo")
public class ProductRepoImpl implements ProductRepo {

    @Autowired
    JdbcTemplate jdbcTemplate;

    @Override
    public boolean isAddProduct(ProductModel model) {

        int value = jdbcTemplate.update(
                "insert into products(pname,price,cid,description,image,stock,create_date) values(?,?,?,?,?,?,now())",
                new Object[]{
                        model.getPname(),
                        model.getPrice(),
                        model.getCid(),
                        model.getDescription(),
                        model.getImage(),
                        model.getStock()
                });

        return value > 0;
    }

    @Override
    public List<ProductModel> getAllProducts() {

        List<ProductModel> list = jdbcTemplate.query(
            "SELECT p.*, c.cname FROM products p INNER JOIN categories c ON p.cid=c.cid",
            (rs,rowNum)->{

                ProductModel p = new ProductModel();

                p.setPid(rs.getInt("pid"));
                p.setPname(rs.getString("pname"));
                p.setPrice(rs.getDouble("price"));
                p.setCid(rs.getInt("cid"));
                p.setCname(rs.getString("cname")); 
                p.setDescription(rs.getString("description"));
                p.setImage(rs.getString("image"));
                p.setStock(rs.getInt("stock"));
                p.setCreate_date(rs.getString("create_date"));

                return p;
            });

        return list;
    }

	@Override
	public boolean isDeleteProductById(int productId) {
		
			
				int value=jdbcTemplate.update("delete from products where pid=?",new Object[] {productId});
				
				return value>0?true:false;
			}

	@Override
	public boolean isUpdateProduct(ProductModel model) {

		        int value = jdbcTemplate.update(
		        "update products set pname=?,price=?,cid=?,description=?,image=?,stock=? where pid=?",
		        model.getPname(),
		        model.getPrice(),
		        model.getCid(),
		        model.getDescription(),
		        model.getImage(),
		        model.getStock(),
		        model.getPid());

		        return value > 0;
		    }

	@Override
	public ProductModel getProductById(int pid) {
		// TODO Auto-generated method stub
		    return jdbcTemplate.queryForObject(
		    "select * from products where pid=?",
		    (rs,rowNum)->{

		        ProductModel p = new ProductModel();

		        p.setPid(rs.getInt("pid"));
		        p.setPname(rs.getString("pname"));
		        p.setPrice(rs.getDouble("price"));
		        p.setCid(rs.getInt("cid"));
		        p.setDescription(rs.getString("description"));
		        p.setImage(rs.getString("image"));
		        p.setStock(rs.getInt("stock"));

		        return p;

		    },pid);
		}

	@Override
	public List<ProductModel> searchProductByName(String name) {

	    List<ProductModel> list = jdbcTemplate.query(
	    "select p.*,c.cname from products p inner join categories c on p.cid=c.cid where pname like ?",
	    new Object[]{"%"+name+"%"},
	    (rs,rowNum)->{

	        ProductModel p = new ProductModel();

	        p.setPid(rs.getInt("pid"));
	        p.setPname(rs.getString("pname"));
	        p.setPrice(rs.getDouble("price"));
	        p.setCid(rs.getInt("cid"));
	        p.setCname(rs.getString("cname"));
	        p.setDescription(rs.getString("description"));
	        p.setImage(rs.getString("image"));
	        p.setStock(rs.getInt("stock"));
	        p.setCreate_date(rs.getString("create_date"));

	        return p;
	    });

	    return list;
	}
		   
}