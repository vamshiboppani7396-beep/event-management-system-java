package com.cems.dao;

import com.cems.util.HibernateUtil;


import java.util.List;
import com.cems.entity.Event;

public interface EventDao {

    void save(Event event);

    void update(Event event);

    void delete(int id);

    Event findById(int id);

    List<Event> findAll();
    
    List<Event> findByVolunteer(int volunteerId);
    
    List<Event> getAllEventsNotRegisteredBy(int volunteerId);
    

}
