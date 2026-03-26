package org.techhub.services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import org.techhub.model.Cart;
import org.techhub.repository.CartRepository;

@Service
public class CartServiceImpl implements CartService {

    @Autowired
    CartRepository repo;

    public void addProductToCart(int pid, int qty) {
        repo.addToCart(pid, qty);
    }

    public List<Cart> viewCart() {
        return repo.getCartItems();
    }

    @Override
    public int clearCart(int uid) {
        return repo.clearCart(uid);
    }
    
    @Override
    public void removeItem(int pid, int uid) {
        repo.removeItem(pid, uid);
    }
}