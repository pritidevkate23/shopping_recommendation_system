package org.techhub.services;

import java.util.List;
import org.techhub.model.Cart;

public interface CartService {
    void addProductToCart(int pid, int qty);
    List<Cart> viewCart();
    public int clearCart(int uid);
    public void removeItem(int pid, int uid);
}