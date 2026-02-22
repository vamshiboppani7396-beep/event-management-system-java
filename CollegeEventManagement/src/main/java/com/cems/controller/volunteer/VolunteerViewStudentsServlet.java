package com.cems.controller.volunteer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.hibernate.Session;
import org.hibernate.query.Query;
import com.cems.util.HibernateUtil;
import com.cems.entity.User;
import com.cems.entity.VolunteerEvent;

import java.io.IOException;
import java.util.List;

@WebServlet("/volunteer/viewStudents")
public class VolunteerViewStudentsServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        User volunteer = (User) req.getSession().getAttribute("user");
        if (volunteer == null) {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            // Use a parameter for the enum value
            String hql = "SELECT ve FROM VolunteerEvent ve " +
                         "JOIN FETCH ve.event e " +
                         "LEFT JOIN FETCH e.registrations r " +
                         "LEFT JOIN FETCH r.user u " +
                         "WHERE ve.volunteer.id = :volId AND ve.status = :approvedStatus";

            List<VolunteerEvent> approvedEvents =
                session.createQuery(hql, VolunteerEvent.class)
                       .setParameter("volId", volunteer.getId())
                       .setParameter("approvedStatus", VolunteerEvent.VolunteerStatus.APPROVED)
                       .list();

            req.setAttribute("assignedEvents", approvedEvents);
            req.getRequestDispatcher("/volunteer/viewStudents.jsp").forward(req, res);
        }
    }
}
