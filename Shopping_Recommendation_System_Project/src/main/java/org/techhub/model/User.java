package org.techhub.model;

import java.util.Date;

import lombok.Getter;
import lombok.Setter;
@Setter
@Getter
public class User {
	private int uid;
    private String name;
    private String email;
    private String password;
    private String role;

}
/*package org.techhub.model;

public class Register {
   private int uid;
   private String name;
   private String email;
   private String password;
   private String role;
   private datetime create_date;
}*/
