package org.techhub.repository;

import java.util.List;
import org.techhub.model.Cart;

public interface CartRepository {

    void addToCart(int pid, int qty);

    List<Cart> getCartItems();
    
    public int clearCart(int uid);
    
    public void removeItem(int pid, int uid);
}