package org.techhub.repository;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import org.techhub.model.Cart;

@Repository
public class CartRepositoryImpl implements CartRepository {

    @Autowired
    JdbcTemplate jdbcTemplate;

    // ✅ Add to Cart
    @Override
    public void addToCart(int pid) {

        String check = "SELECT COUNT(*) FROM cart WHERE pid=?";
        int count = jdbcTemplate.queryForObject(check, Integer.class, pid);

        if (count > 0) {
            // Update quantity
            jdbcTemplate.update(
                "UPDATE cart SET quantity = quantity + 1 WHERE pid=?", pid);
        } else {
            // Insert new
            String insert = "INSERT INTO cart(pid,pname,price,quantity) " +
                            "SELECT pid,pname,price,1 FROM products WHERE pid=?";
            jdbcTemplate.update(insert, pid);
        }
    }

    // ✅ Get Cart Items
    @Override
    public List<Cart> getCartItems() {

        return jdbcTemplate.query("SELECT * FROM cart", (rs, rowNum) -> {
            Cart c = new Cart();
            c.setCartId(rs.getInt("cartId"));
            c.setPid(rs.getInt("pid"));
            c.setPname(rs.getString("pname"));
            c.setPrice(rs.getDouble("price"));
            c.setQuantity(rs.getInt("quantity"));
            return c;
        });
    }
}