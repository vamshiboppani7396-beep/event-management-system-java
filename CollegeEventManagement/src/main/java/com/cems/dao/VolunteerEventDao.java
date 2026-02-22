package com.cems.dao;

import java.util.List;
import com.cems.entity.VolunteerEvent;

public interface VolunteerEventDao {

    // ========== ASSIGNMENT ==========
    void assignVolunteer(int volunteerId, int eventId);

    // ========== STATUS ==========
    void updateStatus(int id, VolunteerEvent.VolunteerStatus status);
    List<VolunteerEvent> findByStatus(VolunteerEvent.VolunteerStatus status);

    // ========== FETCH ==========
    List<VolunteerEvent> findByVolunteerId(int volunteerId);
    List<VolunteerEvent> findByEventId(int eventId);

    // ✅ COORDINATOR VIEW
    List<VolunteerEvent> findAll();

    // ========== SINGLE ROW ==========
    VolunteerEvent findById(int id);
    void update(VolunteerEvent volunteerEvent);
    void delete(int id);

    // ========== VOLUNTEER DASHBOARD ==========
    List<VolunteerEvent> getAssignedEvents(int volunteerId);

    List<VolunteerEvent> findAllWithVolunteerAndEvent();
    
    void save(VolunteerEvent ve);
    
    boolean exists(int volunteerId, int eventId);
  
}
