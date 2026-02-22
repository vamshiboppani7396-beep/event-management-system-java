package com.cems.service.impl;

import java.util.List;

import com.cems.dao.RegistrationDao;
import com.cems.dao.impl.RegistrationDaoImpl;
import com.cems.entity.Registration;
import com.cems.entity.Registration.RegistrationStatus;
import com.cems.service.RegistrationService;

public class RegistrationServiceImpl implements RegistrationService {

    private RegistrationDao registrationDao = new RegistrationDaoImpl();

    @Override
    public void registerForEvent(Registration registration) {
        registrationDao.save(registration);
    }

    @Override
    public void updateRegistration(Registration registration) {
        registrationDao.update(registration);
    }

    @Override
    public Registration getById(int id) {
        return registrationDao.findById(id);
    }

    @Override
    public List<Registration> getAllRegistrations() {
        return registrationDao.findAll();
    }

    @Override
    public List<Registration> getByEvent(int eventId) {
        return registrationDao.findByEvent(eventId);
    }

    @Override
    public List<Registration> getByUser(int userId) {
        return registrationDao.findByUser(userId);
    }

    // ✅ Updated for enum-based status
    @Override
    public void updateStatus(int id, RegistrationStatus status) {
        registrationDao.updateStatus(id, status);
    }

    @Override
    public boolean isAlreadyRegistered(int studentId, int eventId) {
        return registrationDao.exists(studentId, eventId);
    }
    @Override
    public boolean exists(int userId, int eventId) {
        return registrationDao.exists(userId, eventId);
    }
    @Override
    public List<Registration> getAllStudentRegistrations() {
        return registrationDao.findAllByUserRole("STUDENT"); // only students
    }
    @Override
    public List<Registration> getAllVolunteerRegistrations() {
        return registrationDao.findAllByUserRole("VOLUNTEER");
    }

}
