package com.cems.service;

import java.util.List;
import com.cems.entity.VolunteerEvent;

public interface VolunteerEventService {

    // ========== ASSIGNMENT ==========
    void assignVolunteer(int volunteerId, int eventId);

    // ========== COORDINATOR – APPROVAL (ACTION) ==========
    List<VolunteerEvent> getPendingAssignments();
    void approveAssignment(int id);
    void rejectAssignment(int id);

    // ========== COORDINATOR – VIEW (READ ONLY) ==========
    List<VolunteerEvent> getAllVolunteerEventMappings();

    // ========== VOLUNTEER DASHBOARD ==========
    List<VolunteerEvent> getAssignedEvents(int volunteerId);
    
    void updateStatus(int id, VolunteerEvent.VolunteerStatus status);
    
    void save(VolunteerEvent ve);
    
    boolean exists(int volunteerId, int eventId);
    
    List<VolunteerEvent> findAll();
}
