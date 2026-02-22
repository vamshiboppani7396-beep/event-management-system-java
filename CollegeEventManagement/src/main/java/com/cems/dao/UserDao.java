package com.cems.dao;

import java.util.List;
import java.util.Map;
import com.cems.entity.User;

public interface UserDao {

    void save(User user);
    void update(User user);
    void deleteUser(int id);
    User findByEmail(String email);
    User findById(int id);
    List<User> findAll();
    List<User> findByRole(String role);
    List<User> getAllVolunteers();
    Map<User, List<String>> getStudentsWithEvents();
}
