package com.cems.dao;

import java.util.List;
import com.cems.entity.Registration;
import com.cems.entity.Registration.RegistrationStatus;

public interface RegistrationDao {

    void save(Registration registration);

    void update(Registration registration);

    Registration findById(int id);

    List<Registration> findAll();

    List<Registration> findByEvent(int eventId);

    List<Registration> findByUser(int userId);

    void updateStatus(int id, RegistrationStatus status);

    boolean exists(int studentId, int eventId);

    List<Registration> findByStudentId(Long studentId);
    
    List<Registration> findAllByUserRole(String role);
}
