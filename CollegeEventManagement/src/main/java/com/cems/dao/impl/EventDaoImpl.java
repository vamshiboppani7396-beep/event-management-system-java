package com.cems.dao.impl;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import com.cems.dao.EventDao;
import com.cems.entity.Event;
import com.cems.util.HibernateUtil;

public class EventDaoImpl implements EventDao {

    @Override
    public void save(Event event) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Transaction tx = session.beginTransaction();
            session.save(event);
            tx.commit();
        }
    }

    @Override
    public void update(Event event) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Transaction tx = session.beginTransaction();
            session.update(event);
            tx.commit();
        }
    }

    @Override
    public void delete(int id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Transaction tx = session.beginTransaction();
            Event event = session.get(Event.class, id);
            if (event != null) session.delete(event);
            tx.commit();
        }
    }

    @Override
    public Event findById(int id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Event.class, id);
        }
    }

    @Override
    public List<Event> findAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("FROM Event e ORDER BY e.eventDate ASC", Event.class).list();
        }
    }

    @Override
    public List<Event> findByVolunteer(int volunteerId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "SELECT e FROM Event e JOIN e.volunteers v WHERE v.id = :vid";
            return session.createQuery(hql, Event.class)
                          .setParameter("vid", volunteerId)
                          .list();
        }
    }

    @Override
    public List<Event> getAllEventsNotRegisteredBy(int volunteerId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "SELECT e FROM Event e " +
                         "WHERE e.id NOT IN (" +
                         "   SELECT ve.event.id FROM VolunteerEvent ve " +
                         "   WHERE ve.volunteer.id = :volId" +
                         ")";
            Query<Event> query = session.createQuery(hql, Event.class);
            query.setParameter("volId", volunteerId);
            return query.list();
        }
    }
}
