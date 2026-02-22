package com.cems.dao.impl;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.hibernate.Session;
import org.hibernate.query.Query;

import com.cems.dao.UserDao;
import com.cems.entity.User;
import com.cems.util.HibernateUtil;

public class UserDaoImpl implements UserDao {

    @Override
    public void save(User user) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            session.beginTransaction();
            session.save(user);
            session.getTransaction().commit();
        }
    }

    @Override
    public void update(User user) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            session.beginTransaction();
            session.update(user);
            session.getTransaction().commit();
        }
    }

    @Override
    public void deleteUser(int id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            session.beginTransaction();
            User user = session.get(User.class, id);
            if (user != null) session.delete(user);
            session.getTransaction().commit();
        }
    }

    @Override
    public User findById(int id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(User.class, id);
        }
    }

    @Override
    public User findByEmail(String email) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                "FROM User u WHERE u.email = :email", User.class)
                .setParameter("email", email)
                .uniqueResult();
        }
    }

    @Override
    public List<User> findAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("FROM User", User.class).list();
        }
    }

    @Override
    public List<User> findByRole(String role) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<User> query = session.createQuery("FROM User WHERE role = :role", User.class);
            query.setParameter("role", role);
            return query.list();
        }
    }

    @Override
    public List<User> getAllVolunteers() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            List<User> list = session.createQuery(
                "FROM User u WHERE UPPER(TRIM(u.role)) = 'VOLUNTEER'", User.class)
                .list();

            System.out.println("Volunteers fetched: " + list.size());
            for(User u : list) {
                System.out.println(u.getName() + " - " + u.getRole());
            }

            return list;
        }
    }



    @Override
    public Map<User, List<String>> getStudentsWithEvents() {
        Map<User, List<String>> map = new LinkedHashMap<>();
        List<User> students = findByRole("STUDENT");
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            for (User s : students) {
                List<String> events = session.createQuery(
                    "SELECT r.event.title FROM Registration r WHERE r.user.id = :studentId", String.class)
                    .setParameter("studentId", s.getId())
                    .list();
                map.put(s, events);
            }
        }
        return map;
    }
}
