package org.techhub.services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import org.techhub.model.Order;
import org.techhub.repository.OrderRepository;

@Service
public class OrderServiceImpl implements OrderService {

    @Autowired
    private OrderRepository orderRepo;

    @Override
    public int placeOrder(Order order) {
        return orderRepo.save(order);
    }

    @Override
    public List<Order> getOrdersByUser(int uid) {
        return orderRepo.findByUserId(uid);
    }

    @Override
    public int deleteOrder(int orderId) {
        return orderRepo.delete(orderId);
    }
    
    @Override
    public Order getOrderById(int orderId) {
        return orderRepo.getOrderById(orderId);
    }
}