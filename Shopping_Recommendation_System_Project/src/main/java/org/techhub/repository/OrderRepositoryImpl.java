package org.techhub.repository;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.*;
import org.springframework.stereotype.Repository;

import org.techhub.model.Order;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.jdbc.support.GeneratedKeyHolder;

@Repository
public class OrderRepositoryImpl implements OrderRepository {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Override
    public int save(Order order) {

        String sql = "INSERT INTO orders(uid,name,mobile,address,city,pincode,payment,total) VALUES(?,?,?,?,?,?,?,?)";

        KeyHolder keyHolder = new GeneratedKeyHolder();

        jdbcTemplate.update(connection -> {
            PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);

            ps.setInt(1, order.getUid());
            ps.setString(2, order.getName());
            ps.setString(3, order.getMobile());
            ps.setString(4, order.getAddress());
            ps.setString(5, order.getCity());
            ps.setString(6, order.getPincode());
            ps.setString(7, order.getPayment());
            ps.setDouble(8, order.getTotal());

            return ps;
        }, keyHolder);

        return keyHolder.getKey().intValue(); // 🔥 return order_id
    }

    @Override
    public List<Order> findByUserId(int uid) {

        String sql = "SELECT * FROM orders WHERE uid=? ORDER BY order_id DESC";

        return jdbcTemplate.query(sql, new Object[]{uid}, new RowMapper<Order>() {

            public Order mapRow(ResultSet rs, int rowNum) throws SQLException {

                Order o = new Order();
                o.setOrderId(rs.getInt("order_id"));
                o.setName(rs.getString("name"));
                o.setMobile(rs.getString("mobile"));
                o.setCity(rs.getString("city"));
                o.setPayment(rs.getString("payment"));
                o.setTotal(rs.getDouble("total"));
                o.setOrderDate(rs.getTimestamp("order_date"));

                return o;
            }
        });
    }

    @Override
    public int delete(int orderId) {
        String sql = "DELETE FROM orders WHERE order_id=?";
        return jdbcTemplate.update(sql, orderId);
    }
    
    @Override
    public Order getOrderById(int orderId) {

        String sql = "SELECT * FROM orders WHERE order_id=?";

        List<Order> list = jdbcTemplate.query(sql, new Object[]{orderId}, (rs, rowNum) -> {

            Order o = new Order();
            o.setOrderId(rs.getInt("order_id"));
            o.setUid(rs.getInt("uid"));   
            o.setName(rs.getString("name"));
            o.setMobile(rs.getString("mobile"));
            o.setAddress(rs.getString("address"));
            o.setCity(rs.getString("city"));
            o.setPincode(rs.getString("pincode"));
            o.setPayment(rs.getString("payment"));
            o.setTotal(rs.getDouble("total"));
            o.setOrderDate(rs.getTimestamp("order_date"));

            return o;
        });

        return list.isEmpty() ? null : list.get(0);
    }
}