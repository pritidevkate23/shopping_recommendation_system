package org.techhub.services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import org.techhub.model.Cart;
import org.techhub.repository.CartRepository;

@Service
public class CartServiceImpl implements CartService {

    @Autowired
    CartRepository cartRepository;

    @Override
    public void addProductToCart(int pid) {
        cartRepository.addToCart(pid);
    }

    @Override
    public List<Cart> viewCart() {
        return cartRepository.getCartItems();
    }
}