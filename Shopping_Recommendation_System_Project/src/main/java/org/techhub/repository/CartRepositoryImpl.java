package org.techhub.repository;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import org.techhub.model.Cart;

@Repository
public class CartRepositoryImpl implements CartRepository {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Override
    public void addToCart(int pid, int qty) {

        int count = jdbcTemplate.queryForObject(
            "select count(*) from cart where pid = ?",
            Integer.class, pid
        );

        if (count > 0) {
            jdbcTemplate.update(
                "update cart set quantity = quantity + ? where pid = ?",
                qty, pid
            );
        } else {
            jdbcTemplate.update(
                "insert into cart(pid, pname, price, quantity) " +
                "select pid, pname, price, ? from products where pid = ?",
                qty, pid
            );
        }
    }

    @Override
    public List<Cart> getCartItems() {

        return jdbcTemplate.query(
            "select cartid, pid, pname, price, quantity from cart",
            (rs, i) -> {
                Cart c = new Cart();
                c.setCartId(rs.getInt("cartid"));
                c.setPid(rs.getInt("pid"));
                c.setPname(rs.getString("pname"));
                c.setPrice(rs.getDouble("price"));
                c.setQuantity(rs.getInt("quantity"));
                return c;
            }
        );
    }
    
    @Override
    public int clearCart(int uid) {

        String sql = "DELETE FROM cart WHERE uid = ?";
        return jdbcTemplate.update(sql, uid);
    }
    
    @Override
    public void removeItem(int pid, int uid) {

        String sql = "DELETE FROM cart WHERE pid = ? AND uid = ?";
        jdbcTemplate.update(sql, pid, uid);
    }
    
}