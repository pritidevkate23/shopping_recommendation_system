package org.techhub.services;

import org.techhub.model.User;

public interface UserService {
    User getUserByEmail(String email);
    void save(User user);
    User login(String email, String password);
}