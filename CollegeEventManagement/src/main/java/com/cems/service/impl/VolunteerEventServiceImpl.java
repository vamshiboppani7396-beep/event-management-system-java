package com.cems.service.impl;

import java.util.List;

import com.cems.dao.VolunteerEventDao;
import com.cems.dao.impl.VolunteerEventDaoImpl;
import com.cems.entity.VolunteerEvent;
import com.cems.service.VolunteerEventService;

public class VolunteerEventServiceImpl implements VolunteerEventService {

    private final VolunteerEventDao volunteerEventDao = new VolunteerEventDaoImpl();

    // ========== VOLUNTEER REQUEST ==========
    @Override
    public void save(VolunteerEvent ve) {
        volunteerEventDao.save(ve);
    }

    @Override
    public boolean exists(int volunteerId, int eventId) {
        return volunteerEventDao.exists(volunteerId, eventId);
    }

    // ========== ASSIGNMENT ==========
    @Override
    public void assignVolunteer(int volunteerId, int eventId) {
        volunteerEventDao.assignVolunteer(volunteerId, eventId);
    }

    // ========== APPROVAL FLOW ==========
    @Override
    public void approveAssignment(int id) {
        volunteerEventDao.updateStatus(id, VolunteerEvent.VolunteerStatus.APPROVED);
    }

    @Override
    public void rejectAssignment(int id) {
        volunteerEventDao.updateStatus(id, VolunteerEvent.VolunteerStatus.REJECTED);
    }

    @Override
    public List<VolunteerEvent> getPendingAssignments() {
        return volunteerEventDao.findByStatus(VolunteerEvent.VolunteerStatus.PENDING);
    }

    // ========== VOLUNTEER DASHBOARD ==========
    @Override
    public List<VolunteerEvent> getAssignedEvents(int volunteerId) {
        return volunteerEventDao.getAssignedEvents(volunteerId);
    }

    // ========== COORDINATOR VIEW ==========
    @Override
    public List<VolunteerEvent> getAllVolunteerEventMappings() {
        return volunteerEventDao.findAllWithVolunteerAndEvent();
    }

    // ========== GENERIC STATUS UPDATE ==========
    @Override
    public void updateStatus(int id, VolunteerEvent.VolunteerStatus status) {
        volunteerEventDao.updateStatus(id, status);
    }

    @Override
    public List<VolunteerEvent> findAll() {
        return volunteerEventDao.findAllWithVolunteerAndEvent();
    }
}
