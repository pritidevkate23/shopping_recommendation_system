package org.techhub.services;

import java.util.List;
import org.techhub.model.OrderItem;

public interface OrderItemService {

    int saveItem(OrderItem item);

    List<OrderItem> getItemsByOrder(int oid);
}