package com.cems.service;

import java.util.List;
import java.util.Map;
import com.cems.entity.User;

public interface UserService {

    // Basic user operations
    void saveUser(User user);

    void registerUser(User user);

    void updateUser(User user);

    void deleteUser(int id);

    User login(String email, String password);

    User getUserById(int id);
    
    List<User> getAllStudents();

    List<User> getUsersByRole(String role);

    List<User> getAllUsers();

    // Optional: mapping students with events
    Map<User, List<String>> getStudentsWithEvents();

    // Volunteers
    List<User> getAllVolunteers(); // fetch all users with role = VOLUNTEER
    
    boolean emailExists(String email);


}
