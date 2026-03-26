package org.techhub.repository;

import java.util.List;
import org.techhub.model.OrderItem;

public interface OrderItemRepository {

    int save(OrderItem item);

    List<OrderItem> findByOrderId(int oid);
}