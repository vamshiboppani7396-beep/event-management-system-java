package com.cems.service;

import java.util.List;
import com.cems.entity.Event;
import com.cems.util.HibernateUtil;


public interface EventService {

    void addEvent(Event event);

    void updateEvent(Event event);

    void deleteEvent(int id);

    Event getEventById(int id);
    
    List<Event> getAllEvents();
    
    List<Event> getEventsByVolunteer(int volunteerId);
    
    List<Event> getAllEventsNotRegisteredBy(int volunteerId);

}
