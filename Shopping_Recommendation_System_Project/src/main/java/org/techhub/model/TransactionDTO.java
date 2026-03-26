package org.techhub.model;

import java.time.LocalDate;

import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
public class TransactionDTO {

    private int tid;
    private int uid;
    private String name;
    private String email;
    private String role;
    private double amount;
    private String type;
    private LocalDate date;

    
}
