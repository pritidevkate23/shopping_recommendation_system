package org.techhub.repository;


import org.techhub.model.User;

public interface UserRepository {
    User findByEmail(String email);
    void save(User user);
    User login(String email, String password);
}