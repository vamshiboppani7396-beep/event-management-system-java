package com.cems.controller.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.hibernate.Session;
import org.hibernate.query.Query;
import com.cems.util.HibernateUtil;
import com.cems.entity.User;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/viewVolunteers")
public class AdminViewVolunteerServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            // Fetch all users with role 'VOLUNTEER'
            String hql = "FROM User u WHERE u.role = :role";
            Query<User> query = session.createQuery(hql, User.class);
            query.setParameter("role", "VOLUNTEER");

            List<User> volunteers = query.list();

            // Set list in request scope
            request.setAttribute("volunteers", volunteers);

            // Forward to JSP
            request.getRequestDispatcher("/admin/viewVolunteers.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error fetching volunteers");
        }
    }
}
