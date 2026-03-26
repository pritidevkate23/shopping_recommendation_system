package org.techhub.model;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class OrderItem {

    private int id;
    private int oid;
    private int pid;
    private int quantity;
    private double price;
}