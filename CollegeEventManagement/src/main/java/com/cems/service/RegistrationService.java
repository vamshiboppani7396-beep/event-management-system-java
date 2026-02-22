package com.cems.service;

import java.util.List;
import com.cems.entity.Registration;
import com.cems.entity.Registration.RegistrationStatus;
import com.cems.util.HibernateUtil;


public interface RegistrationService {

    void registerForEvent(Registration registration);

    void updateRegistration(Registration registration);

    Registration getById(int id);

    List<Registration> getAllRegistrations();

    List<Registration> getByEvent(int eventId);

    List<Registration> getByUser(int userId);
    void updateStatus(int id, RegistrationStatus status);
    
    List<Registration> getAllStudentRegistrations();
    
    boolean isAlreadyRegistered(int studentId, int eventId);
    boolean exists(int userId, int eventId);
    
    List<Registration> getAllVolunteerRegistrations();

   
}
