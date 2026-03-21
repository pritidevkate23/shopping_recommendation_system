package org.techhub.services;

import java.util.List;
import org.techhub.model.Cart;

public interface CartService {

    void addProductToCart(int pid);

    List<Cart> viewCart();
}