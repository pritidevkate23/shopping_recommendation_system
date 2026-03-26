package org.techhub.services;

import java.util.List;
import org.techhub.model.Order;

public interface OrderService {

    int placeOrder(Order order);

    List<Order> getOrdersByUser(int uid);

    int deleteOrder(int orderId);
    
    Order getOrderById(int orderId);
}