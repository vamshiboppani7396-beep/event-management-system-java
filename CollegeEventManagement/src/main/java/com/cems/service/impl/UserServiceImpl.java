package com.cems.service.impl;

import java.util.List;
import java.util.Map;
import com.cems.dao.UserDao;
import com.cems.dao.impl.UserDaoImpl;
import com.cems.entity.User;
import com.cems.service.UserService;

public class UserServiceImpl implements UserService {

    private final UserDao userDao = new UserDaoImpl();

    @Override
    public void saveUser(User user) { 
    	userDao.save(user);
    }

    @Override
    public void registerUser(User user) { 
    	userDao.save(user);
    }

    @Override
    public void updateUser(User user) { 
    	userDao.update(user);
    }

    @Override
    public void deleteUser(int id) { 
    	userDao.deleteUser(id); 
    }

    @Override
    public User login(String email, String password) {
        User user = userDao.findByEmail(email);
        return (user != null && user.getPassword().equals(password)) ? user : null;
    }

    @Override
    public List<User> getUsersByRole(String role) { 
    	return userDao.findByRole(role); 
    }

    @Override
    public User getUserById(int id) { 
    	return userDao.findById(id);
    }

    @Override
    public List<User> getAllUsers() { 
    	return userDao.findAll();
    }

    @Override
    public Map<User, List<String>> getStudentsWithEvents() {
    	return userDao.getStudentsWithEvents(); 
    }
    @Override
    public List<User> getAllVolunteers() {
        List<User> list = userDao.getAllVolunteers();
        System.out.println("Service fetched volunteers: " + list.size());
        for (User u : list) {
            System.out.println(u.getName() + " - " + u.getRole());
        }
        return list;
    }
    @Override
    public boolean emailExists(String email) {
        return userDao.findByEmail(email) != null;
    }
    @Override
    public List<User> getAllStudents() {
        return userDao.findByRole("STUDENT");
    }


    }
