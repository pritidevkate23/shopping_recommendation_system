package org.techhub.model;

import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
public class ProductModel {

	private int pid;
    private String pname;
    private double price;
    private int cid;
    private String cname;
    private String description;
    private String image;
    private int stock;
    private String create_date;
}
