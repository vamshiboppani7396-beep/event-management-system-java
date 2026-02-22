package com.cems.dao.impl;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import com.cems.dao.RegistrationDao;
import com.cems.entity.Registration;
import com.cems.entity.Registration.RegistrationStatus;
import com.cems.util.HibernateUtil;

public class RegistrationDaoImpl implements RegistrationDao {

    @Override
    public void save(Registration registration) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.save(registration);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }

    @Override
    public void update(Registration registration) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.update(registration);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }

    @Override
    public Registration findById(int id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Registration.class, id);
        }
    }

    @Override
    public List<Registration> findAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "SELECT r FROM Registration r " +
                         "JOIN FETCH r.user " +
                         "JOIN FETCH r.event";
            return session.createQuery(hql, Registration.class)
                          .getResultList();
        }
    }

    @Override
    public List<Registration> findByEvent(int eventId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "FROM Registration r "
                       + "JOIN FETCH r.user "
                       + "JOIN FETCH r.event "
                       + "WHERE r.event.id = :eventId";
            return session.createQuery(hql, Registration.class)
                          .setParameter("eventId", eventId)
                          .getResultList();
        }
    }

    @Override
    public List<Registration> findByUser(int userId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "FROM Registration r "
                       + "JOIN FETCH r.event "
                       + "WHERE r.user.id = :userId";
            return session.createQuery(hql, Registration.class)
                          .setParameter("userId", userId)
                          .getResultList();
        }
    }

    @Override
    public void updateStatus(int id, RegistrationStatus status) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            Registration reg = session.get(Registration.class, id);
            if (reg != null) {
                reg.setStatus(status);
                session.update(reg);
            }
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }

    @Override
    public boolean exists(int studentId, int eventId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "SELECT COUNT(r) FROM Registration r "
                       + "WHERE r.user.id = :uid AND r.event.id = :eid";
            Long count = session.createQuery(hql, Long.class)
                                .setParameter("uid", studentId)
                                .setParameter("eid", eventId)
                                .uniqueResult();
            return count != null && count > 0;
        }
    }

    @Override
    public List<Registration> findByStudentId(Long studentId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "FROM Registration r "
                       + "JOIN FETCH r.event "
                       + "WHERE r.user.id = :sid";
            return session.createQuery(hql, Registration.class)
                          .setParameter("sid", studentId)
                          .getResultList();
        }
    }
    @Override
    public List<Registration> findAllByUserRole(String role) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "FROM Registration r " +
                         "JOIN FETCH r.user " +
                         "JOIN FETCH r.event " +
                         "WHERE r.user.role = :role";
            return session.createQuery(hql, Registration.class)
                          .setParameter("role", role)
                          .getResultList();
        }
    }
}
