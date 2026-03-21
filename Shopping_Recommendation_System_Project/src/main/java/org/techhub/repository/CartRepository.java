package org.techhub.repository;

import java.util.List;
import org.techhub.model.Cart;

public interface CartRepository {

    void addToCart(int pid);

    List<Cart> getCartItems();
}