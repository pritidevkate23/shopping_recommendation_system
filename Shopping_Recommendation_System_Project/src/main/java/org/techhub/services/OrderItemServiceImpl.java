package org.techhub.services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.techhub.model.OrderItem;
import org.techhub.repository.OrderItemRepository;

@Service
public class OrderItemServiceImpl implements OrderItemService {

    @Autowired
    private OrderItemRepository repo;

    @Override
    public int saveItem(OrderItem item) {
        return repo.save(item);
    }

    @Override
    public List<OrderItem> getItemsByOrder(int oid) {
        return repo.findByOrderId(oid);
    }
}