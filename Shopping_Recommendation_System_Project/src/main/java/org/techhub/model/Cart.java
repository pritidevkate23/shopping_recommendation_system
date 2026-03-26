package org.techhub.model;

import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
public class Cart {

    private int cartId;
    private int pid;
    private String pname;
    private double price;
    private int quantity;

    
}