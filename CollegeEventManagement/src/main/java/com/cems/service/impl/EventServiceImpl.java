package com.cems.service.impl;

import java.util.List;

import com.cems.dao.EventDao;
import com.cems.dao.impl.EventDaoImpl;
import com.cems.entity.Event;
import com.cems.service.EventService;
import com.cems.util.HibernateUtil;


public class EventServiceImpl implements EventService {

    private EventDao eventDao = new EventDaoImpl();

    @Override
    public void addEvent(Event event) {
        eventDao.save(event);
    }

    @Override
    public void updateEvent(Event event) {
        eventDao.update(event);
    }

    @Override
    public void deleteEvent(int id) {
        eventDao.delete(id);
    }

    @Override
    public Event getEventById(int id) {
        return eventDao.findById(id);
    }

    @Override
    public List<Event> getAllEvents() {
        return eventDao.findAll();
    }
    @Override
    public List<Event> getEventsByVolunteer(int volunteerId) {
        return eventDao.findByVolunteer(volunteerId);
    }
    @Override
    public List<Event> getAllEventsNotRegisteredBy(int volunteerId) {
        return eventDao.getAllEventsNotRegisteredBy(volunteerId);
    }

}
