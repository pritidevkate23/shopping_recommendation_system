package org.techhub.repository;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.*;
import org.springframework.stereotype.Repository;
import org.techhub.model.OrderItem;

@Repository
public class OrderItemRepositoryImpl implements OrderItemRepository {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Override
    public int save(OrderItem item) {

        String sql = "INSERT INTO order_items(oid,pid,quantity,price) VALUES(?,?,?,?)";

        return jdbcTemplate.update(sql,
                item.getOid(),
                item.getPid(),
                item.getQuantity(),
                item.getPrice());
    }

    @Override
    public List<OrderItem> findByOrderId(int oid) {

        String sql = "SELECT * FROM order_items WHERE oid=?";

        return jdbcTemplate.query(sql, new Object[]{oid}, (rs, rowNum) -> {

            OrderItem oi = new OrderItem();
            oi.setId(rs.getInt("id"));
            oi.setOid(rs.getInt("oid"));
            oi.setPid(rs.getInt("pid"));
            oi.setQuantity(rs.getInt("quantity"));
            oi.setPrice(rs.getDouble("price"));

            return oi;
        });
    }
}