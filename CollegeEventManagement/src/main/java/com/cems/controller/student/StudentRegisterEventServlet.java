package com.cems.controller.student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.cems.entity.Event;
import com.cems.entity.Registration;
import com.cems.entity.User;
import com.cems.util.HibernateUtil;

@WebServlet("/student/registerEvent")
public class StudentRegisterEventServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("studentId") == null) {
            response.sendRedirect("../login.jsp");
            return;
        }

        int studentId = (int) session.getAttribute("studentId");
        int eventId = Integer.parseInt(request.getParameter("eventId"));

        try (Session hsession = HibernateUtil.getSessionFactory().openSession()) {

            // Check if registration already exists
            Long count = hsession.createQuery(
                    "SELECT COUNT(r.id) FROM Registration r " +
                    "WHERE r.user.id = :uid AND r.event.id = :eid",
                    Long.class)
                    .setParameter("uid", studentId)
                    .setParameter("eid", eventId)
                    .uniqueResult();

            if (count == 0) {
                Transaction tx = hsession.beginTransaction();

                User student = hsession.get(User.class, studentId);
                Event event = hsession.get(Event.class, eventId);

                if (student != null && event != null) {
                    Registration registration = new Registration(student, event, Registration.RegistrationStatus.PENDING);
                    hsession.save(registration);
                    tx.commit();
                } else {
                    // Optional: handle invalid user or event
                    if (tx != null && tx.isActive()) tx.rollback();
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            // Optional: add proper error handling / redirect
        }

        response.sendRedirect("events");
    }
}
