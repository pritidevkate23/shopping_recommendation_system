package org.techhub.repository;


import java.util.List;
import org.techhub.model.Order;

public interface OrderRepository {

    int save(Order order);

    List<Order> findByUserId(int uid);

    int delete(int orderId);
    
    Order getOrderById(int orderId);
}