package com.cems.dao.impl;

import java.util.List;
import org.hibernate.Session;
import org.hibernate.Transaction;
import com.cems.dao.VolunteerEventDao;
import com.cems.entity.VolunteerEvent;
import com.cems.util.HibernateUtil;

public class VolunteerEventDaoImpl implements VolunteerEventDao {

	@Override
	public void assignVolunteer(int volunteerId, int eventId) {
	    Transaction tx = null;
	    try (Session session = HibernateUtil.getSessionFactory().openSession()) {
	        tx = session.beginTransaction();

	        
	        String checkHql = "FROM VolunteerEvent ve WHERE ve.volunteer.id = :vid AND ve.event.id = :eid";
	        List<?> existing = session.createQuery(checkHql)
	                .setParameter("vid", volunteerId)
	                .setParameter("eid", eventId)
	                .list();

	        if (!existing.isEmpty()) {
	            return; // already requested
	        }

	        VolunteerEvent ve = new VolunteerEvent();
	        ve.setVolunteer(session.get(com.cems.entity.User.class, volunteerId));
	        ve.setEvent(session.get(com.cems.entity.Event.class, eventId));
	        ve.setStatus(VolunteerEvent.VolunteerStatus.PENDING);

	        session.save(ve);
	        tx.commit();
	    } catch (Exception e) {
	        if (tx != null) tx.rollback();
	        throw e;
	    }
	}


    @Override
    public void updateStatus(int id, VolunteerEvent.VolunteerStatus status) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            VolunteerEvent ve = session.get(VolunteerEvent.class, id);
            if (ve != null) {
                ve.setStatus(status); // ✅ correctly set enum status
                session.update(ve);
            }
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }

    @Override
    public List<VolunteerEvent> findByStatus(VolunteerEvent.VolunteerStatus status) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "FROM VolunteerEvent ve " +
                         "JOIN FETCH ve.volunteer " +
                         "JOIN FETCH ve.event " +
                         "WHERE ve.status = :status";
            return session.createQuery(hql, VolunteerEvent.class)
                          .setParameter("status", status)
                          .getResultList();
        }
    }

    @Override
    public List<VolunteerEvent> findByVolunteerId(int volunteerId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "FROM VolunteerEvent ve " +
                         "JOIN FETCH ve.event e " +
                         "WHERE ve.volunteer.id = :vid";
            return session.createQuery(hql, VolunteerEvent.class)
                          .setParameter("vid", volunteerId)
                          .getResultList();
        }
    }

    @Override
    public List<VolunteerEvent> findByEventId(int eventId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "FROM VolunteerEvent ve " +
                         "JOIN FETCH ve.volunteer v " +
                         "WHERE ve.event.id = :eid";
            return session.createQuery(hql, VolunteerEvent.class)
                          .setParameter("eid", eventId)
                          .getResultList();
        }
    }

    @Override
    public List<VolunteerEvent> findAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "FROM VolunteerEvent ve " +
                         "JOIN FETCH ve.volunteer " +
                         "JOIN FETCH ve.event";
            return session.createQuery(hql, VolunteerEvent.class)
                          .getResultList();
        }
    }

    @Override
    public VolunteerEvent findById(int id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(VolunteerEvent.class, id);
        }
    }

    @Override
    public void update(VolunteerEvent volunteerEvent) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.update(volunteerEvent);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }

    @Override
    public void delete(int id) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            VolunteerEvent ve = session.get(VolunteerEvent.class, id);
            if (ve != null) session.delete(ve);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }

    // =========================
    // VOLUNTEER DASHBOARD
    // =========================
    @Override
    public List<VolunteerEvent> getAssignedEvents(int volunteerId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "SELECT DISTINCT ve FROM VolunteerEvent ve " +
                         "JOIN FETCH ve.event e " +
                         "LEFT JOIN FETCH e.registrations r " +
                         "LEFT JOIN FETCH r.user u " +
                         "WHERE ve.volunteer.id = :vid AND ve.status = :approvedStatus";
            return session.createQuery(hql, VolunteerEvent.class)
                          .setParameter("vid", volunteerId)
                          .setParameter("approvedStatus", VolunteerEvent.VolunteerStatus.APPROVED)
                          .getResultList();
        }
    }

    @Override
    public List<VolunteerEvent> findAllWithVolunteerAndEvent() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "FROM VolunteerEvent ve " +
                         "JOIN FETCH ve.volunteer " +
                         "JOIN FETCH ve.event";
            return session.createQuery(hql, VolunteerEvent.class)
                          .getResultList();
        }
    }
    @Override
    public void save(VolunteerEvent ve) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.save(ve);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }

    @Override
    public boolean exists(int volunteerId, int eventId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "SELECT COUNT(ve) FROM VolunteerEvent ve " +
                         "WHERE ve.volunteer.id = :vid AND ve.event.id = :eid";
            Long count = session.createQuery(hql, Long.class)
                    .setParameter("vid", volunteerId)
                    .setParameter("eid", eventId)
                    .uniqueResult();
            return count != null && count > 0;
        }
    }

}
