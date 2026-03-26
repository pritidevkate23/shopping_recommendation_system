package org.techhub.model;

import java.util.Date;

import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
public class Order {

    private int orderId;
    private int uid;
    private String name;
    private String mobile;
    private String address;
    private String city;
    private String pincode;
    private String payment;
    private double total;
    private Date orderDate;

    // Getters & Setters
    
}